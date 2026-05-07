import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../bloc/salary_bloc.dart';

class AddSalaryPage extends StatefulWidget {
  final DateTime currentMonth;

  const AddSalaryPage({
    super.key,
    required this.currentMonth,
  });

  @override
  State<AddSalaryPage> createState() => _AddSalaryPageState();
}

class _AddSalaryPageState extends State<AddSalaryPage> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  
  DateTime _selectedMonth = DateTime.now();
  bool _isRecurring = false;

  @override
  void initState() {
    super.initState();
    _selectedMonth = widget.currentMonth;
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _selectMonth() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedMonth,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      initialDatePickerMode: DatePickerMode.year,
    );
    if (picked != null && picked != _selectedMonth) {
      setState(() {
        _selectedMonth = DateTime(picked.year, picked.month, 1);
      });
    }
  }

  void _saveSalary() {
    if (_formKey.currentState!.validate()) {
      final amount = double.parse(_amountController.text);
      
      context.read<SalaryBloc>().add(AddSalary(
        amount: amount,
        month: _selectedMonth,
        isRecurring: _isRecurring,
      ));
      
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Salary'),
        actions: [
          TextButton(
            onPressed: _saveSalary,
            child: const Text('Save'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Amount field
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Monthly Salary',
                  prefixIcon: Icon(Icons.attach_money),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your salary';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  if (double.parse(value) <= 0) {
                    return 'Salary must be greater than 0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Month picker
              InkWell(
                onTap: _selectMonth,
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Month',
                    prefixIcon: Icon(Icons.calendar_today),
                  ),
                  child: Text(
                    DateFormat('MMMM yyyy').format(_selectedMonth),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              
              // Recurring checkbox
              CheckboxListTile(
                title: const Text('Set as recurring monthly salary'),
                subtitle: const Text('This salary will be applied to future months'),
                value: _isRecurring,
                onChanged: (value) {
                  setState(() {
                    _isRecurring = value ?? false;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
              ),
              const SizedBox(height: 32),
              
              // Save button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveSalary,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text(
                    'Save Salary',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
} 