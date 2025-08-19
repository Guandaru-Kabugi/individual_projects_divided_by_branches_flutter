import 'package:expense_tracker/models/expense.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

final formatter = DateFormat.yMd();

class NewExpense extends StatefulWidget{
  const NewExpense({super.key, required this.onAddExpense});

  final Function(Expense expense) onAddExpense;

  @override
  State<NewExpense> createState() {
    return _NewExpenseState();
  }
}

class _NewExpenseState extends State<NewExpense>{

  // var _enteredTitle = '';

  // void _saveTitleInput(String input){
  //   _enteredTitle = input;
  // }
  DateTime? _selectedDate;
  Category _selectedCategory = Category.food;
 void _presentDatePicker() async{
    final now = DateTime.now();
    final firstDate = DateTime(now.year - 1, now.month, now.day);
    final lastDate = DateTime(now.year + 1, now.month, now.day);
    final pickedDate = await showDatePicker(
      context: context, 
      initialDate: now,
      firstDate: firstDate, 
      lastDate: lastDate
      );
      setState(() {
        _selectedDate = pickedDate;
        print(_selectedDate);
      });
      
  }
  //add validation
 
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  // the dipose will be closed when the user taps outside of it
   void _submitExpenseData(){
    final enteredAmount = double.tryParse(_amountController.text);
    if(enteredAmount == null || enteredAmount <= 0){
      showDialog(
        context: context, 
        builder: (ctx) => AlertDialog(
          title: const Text('Invalid Amount'),
          content: const Text('Please enter a valid amount greater than zero.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop(); // Close the dialog
              }, 
              child: const Text('Okay')),
          ],
        ));
        return;
       // If the amount is not a valid number or less than or equal to zero, do not proceed
    }
    if(_titleController.text.trim().isEmpty){
      showDialog(
        context: context, 
        builder: (ctx) => AlertDialog(
          title: const Text('Invalid Title'),
          content: const Text('Please enter a valid text innput.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop(); // Close the dialog
              }, 
              child: const Text('Okay')),
          ],
        ));
        return; // If the title is empty, do not proceed
    }
    if(_selectedDate == null){
      showDialog(
        context: context, 
        builder: (ctx) => AlertDialog(
          title: const Text('Invalid Date'),
          content: const Text('Please select a valid date.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop(); // Close the dialog
              }, 
              child: const Text('Okay')),
          ],
        ));
        return; // If no date is selected, do not proceed
    }


    widget.onAddExpense(
      Expense(
        title: _titleController.text,
        amount: enteredAmount,
        date: _selectedDate!,
        category: _selectedCategory,
      ),
    );
  

   }
  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Column(
        children: [
          TextField(
            //onChanged: _saveTitleInput,
            controller: _titleController,
            maxLength: 50,
            decoration: const InputDecoration(
              label: Text('Title'),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _amountController,
                  decoration: const InputDecoration(
                    prefixText: '\$ ',
                    label: Text('Amount'),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(_selectedDate == null ? 'No Selected Date:' : formatter.format(_selectedDate!)),
                    IconButton(
                      onPressed: _presentDatePicker, 
                      icon: Icon(Icons.calendar_month
                      ),
                      ),                
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              ElevatedButton(onPressed: _submitExpenseData, 
              child: Text('Save Expense')),
              const Spacer(),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close the overlay
                }, 
                child: Text('Cancel')),
                const Spacer(),
                DropdownButton(
                  value: _selectedCategory,
                  items: Category.values.map((category) {
                    return DropdownMenuItem(

                      value: category,
                      child: Row(
                        children: [
                          Icon(categoryIcons[category]),
                          const SizedBox(width: 8),
                          Text(category.name.toUpperCase()),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (value){
                    if (value == null) {
                      return;
                      }
                    setState(() {
                      _selectedCategory = value;
                    }); // Update the selected category
                  },
                  )
            ],
          )
        ],
      ),
      );
      
  }
}