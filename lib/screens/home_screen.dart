import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:purchase/screens/add_purchase_screen.dart';
import '../providers/purchase_provider.dart';
import 'package:intl/intl.dart';
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PurchaseProvider>();
    return Scaffold(
      appBar: AppBar(title: Text('Мои покупки')),
       floatingActionButton:
    //FloatingActionButton(
      //   onPressed: () {
      //     Navigator.pushNamed(context, '/add');
      //   },
      FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => AddPurchaseScreen()),
        ),
        child: Icon(Icons.add),
      ),
      body: FutureBuilder(
        future: provider.initHive(),

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            itemCount: provider.purchases.length,
            itemBuilder: (context, index) {
              final purchase = provider.purchases[index];
              return ListTile(
                title: Text(purchase.name),
                subtitle: Text('${purchase.amount} ₽'),
                trailing:Row( mainAxisSize: MainAxisSize.min,
                  children: [  Text(DateFormat('dd.MM.yyyy').format(purchase.date)),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => provider.deletePurchase(purchase.id),
                    ),
                ]
                ),


              );
            },
          );
        },
      ),
        backgroundColor: Color.fromARGB(255, 144, 138, 227)
    );
  }
}