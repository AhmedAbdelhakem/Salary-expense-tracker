import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../bloc/salary_bloc.dart';
import '../../data/models/settings_model.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _userNameController;
  late final TextEditingController _lowBalanceController;
  late final TextEditingController _percentageController;
  late final TextEditingController _salaryReminderController;

  bool _enableNotifications = false;
  bool _enableLowBalanceAlerts = false;
  bool _enableSalaryReminders = false;
  String _currency = 'EGP';
  String _currencySymbol = 'EGP';
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _userNameController = TextEditingController();
    _lowBalanceController = TextEditingController();
    _percentageController = TextEditingController();
    _salaryReminderController = TextEditingController();

    // Initialize with current state once
    final state = context.read<SalaryBloc>().state;
    if (state is SalaryLoaded) {
      _loadFromSettings(state.settings);
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _userNameController.dispose();
    _lowBalanceController.dispose();
    _percentageController.dispose();
    _salaryReminderController.dispose();
    super.dispose();
  }

  void _loadFromSettings(SettingsModel settings) {
    _userNameController.text = settings.userName;
    _lowBalanceController.text = settings.lowBalanceThreshold.toString();
    _percentageController.text = settings.percentageThreshold.toString();
    _salaryReminderController.text = settings.salaryReminderDay.toString();
    _enableNotifications = settings.enableNotifications;
    _enableLowBalanceAlerts = settings.enableLowBalanceAlerts;
    _enableSalaryReminders = settings.enableSalaryReminders;
    _currency = settings.currency;
    _currencySymbol = settings.currencySymbol;
  }

  void _saveSettings() {
    if (_formKey.currentState!.validate()) {
      final state = context.read<SalaryBloc>().state;
      if (state is SalaryLoaded) {
        final updatedSettings = state.settings.copyWith(
          userName: _userNameController.text.trim(),
          currency: _currency,
          currencySymbol: _currencySymbol,
          enableNotifications: _enableNotifications,
          enableLowBalanceAlerts: _enableLowBalanceAlerts,
          enableSalaryReminders: _enableSalaryReminders,
          lowBalanceThreshold: double.parse(_lowBalanceController.text),
          percentageThreshold: double.parse(_percentageController.text),
          salaryReminderDay: int.parse(_salaryReminderController.text),
        );

        context.read<SalaryBloc>().add(UpdateSettings(updatedSettings));
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Settings saved successfully')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SalaryBloc, SalaryState>(
      listener: (context, state) {
        // Only load settings the first time if we missed initState
        if (!_initialized && state is SalaryLoaded) {
          setState(() {
            _loadFromSettings(state.settings);
            _initialized = true;
          });
        }
      },
      child: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isExpanded = constraints.maxWidth > 600;
            final padding = isExpanded ? 40.0 : 20.0;
            
            return SingleChildScrollView(
              padding: EdgeInsets.all(padding),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Text(
                      'Settings',
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                const SizedBox(height: 24),

                // Profile Section
                _buildSectionHeader('Profile'),
                _buildCard(
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _userNameController,
                        decoration: const InputDecoration(
                          labelText: 'Your Name',
                          prefixIcon: Icon(Icons.person_outline),
                        ),
                        validator: (value) =>
                            value?.isEmpty ?? true ? 'Enter your name' : null,
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        value: _currencySymbol,
                        decoration: const InputDecoration(
                          labelText: 'Currency',
                          prefixIcon: Icon(Icons.payments_outlined),
                        ),
                        items: const [
                          DropdownMenuItem(value: '£', child: Text('EGP (£)')),
                          DropdownMenuItem(value: '\$', child: Text('USD (\$)')),
                          DropdownMenuItem(value: '€', child: Text('EUR (€)')),
                        ],
                        onChanged: (val) {
                          setState(() {
                            _currencySymbol = val!;
                            if (val == '£') _currency = 'EGP';
                            if (val == '\$') _currency = 'USD';
                            if (val == '€') _currency = 'EUR';
                          });
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),
                _buildSectionHeader('Notifications & Alerts'),
                _buildCard(
                  child: Column(
                    children: [
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Push Notifications',
                            style: TextStyle(fontWeight: FontWeight.w500)),
                        subtitle: const Text('Receive all alerts'),
                        activeColor: Theme.of(context).primaryColor,
                        value: _enableNotifications,
                        onChanged: (val) =>
                            setState(() => _enableNotifications = val),
                      ),
                      const Divider(),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Low Balance Alert',
                            style: TextStyle(fontWeight: FontWeight.w500)),
                        activeColor: Theme.of(context).primaryColor,
                        value: _enableLowBalanceAlerts,
                        onChanged: _enableNotifications
                            ? (val) =>
                                setState(() => _enableLowBalanceAlerts = val)
                            : null,
                      ),
                      if (_enableLowBalanceAlerts) ...[
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _lowBalanceController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  labelText: 'Threshold',
                                  prefixText: _currencySymbol,
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Required';
                                  }
                                  if (double.tryParse(value) == null) {
                                    return 'Invalid';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: TextFormField(
                                controller: _percentageController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  labelText: 'Percentage',
                                  suffixText: '%',
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Required';
                                  }
                                  final p = double.tryParse(value);
                                  if (p == null || p < 0 || p > 100) {
                                    return '0-100';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                      ],
                      const Divider(),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Salary Reminder',
                            style: TextStyle(fontWeight: FontWeight.w500)),
                        activeColor: Theme.of(context).primaryColor,
                        value: _enableSalaryReminders,
                        onChanged: _enableNotifications
                            ? (val) =>
                                setState(() => _enableSalaryReminders = val)
                            : null,
                      ),
                      if (_enableSalaryReminders) ...[
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _salaryReminderController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Reminder Day of Month',
                            prefixIcon: Icon(Icons.calendar_today),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Required';
                            }
                            final day = int.tryParse(value);
                            if (day == null || day < 1 || day > 31) {
                              return '1-31';
                            }
                            return null;
                          },
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _saveSettings,
                    child: const Text('Save Changes'),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        );
        },
      ),
    ),
  );
}

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 4),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppTheme.accentColor,
        ),
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}
