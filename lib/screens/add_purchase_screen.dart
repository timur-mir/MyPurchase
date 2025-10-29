import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/purchase.dart';
import '../providers/purchase_provider.dart';

class AddPurchaseScreen extends StatefulWidget {
  @override
  _AddPurchaseScreenState createState() => _AddPurchaseScreenState();
}

class _AddPurchaseScreenState extends State<AddPurchaseScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController nameController;
  late TextEditingController amountController;
  String category = 'Продукты';

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    amountController = TextEditingController();
  }

  @override
  void dispose() {
    nameController.dispose();
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Добавить покупку'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(labelText: 'Название покупки'),
                validator: (value) {
                  if (value!.isEmpty) return 'Введите название';
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: 'Сумма'),
                validator: (value) {
                  if (value!.isEmpty) return 'Введите сумму';
                  return null;
                },
              ),
              SizedBox(height: 16),
              DropdownButton(
                value: category,
                items: ['Продукты', 'Развлечения', 'Транспорт', 'Другое'].map((String cat) {
                  return DropdownMenuItem(
                    value: cat,
                    child: Text(cat),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    category = value!;
                  });
                },
              ),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final purchase = Purchase(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      name: nameController.text,
                      amount: double.parse(amountController.text),
                      date: DateTime.now(),
                      category: category,
                    );
                    context.read<PurchaseProvider>().addPurchase(purchase);
                    Navigator.pop(context);
                  }
                },
                child: Text('Сохранить'),
              )
            ],
          ),
        ),
      ),
        backgroundColor: Color.fromARGB(255, 159, 213, 131)
    );
  }
}