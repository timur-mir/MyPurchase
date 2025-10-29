import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/purchase_provider.dart';

class StatsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PurchaseProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text('Статистика расходов'),
      ),
      body: FutureBuilder(
        future: provider.initHive(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          final totalAmount = provider.purchases.fold(
              0.0, (sum, purchase) => sum + purchase.amount);

          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Общая сумма: ${totalAmount.toStringAsFixed(2)} ₽',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 24),
                  Text(
                      'Расходы по категориям:', style: TextStyle(fontSize: 18)),
                  SizedBox(height: 16),
                  ListView.separated(
                    shrinkWrap: true,
                    itemCount: provider.purchases.length,
                    itemBuilder: (context, index) {
                      final purchase = provider.purchases[index];
                      return ListTile(
                        title: Text(purchase.category),
                        subtitle: Text('${purchase.name}  ${purchase.amount}₽'),
                        trailing: Text(DateFormat('dd.MM.yyyy').format(
                            purchase.date)),
                      );
                    },
                    separatorBuilder: (BuildContext context, int index)=> Divider(),
                  ),
                ],
              ),
            ),
          );
        }
    ),
        backgroundColor: Color.fromARGB(255, 243, 155, 168)
    );

    }
    }
