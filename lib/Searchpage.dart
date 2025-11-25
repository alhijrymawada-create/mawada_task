import 'package:flutter/material.dart';

class list {
  final String title;
  final String subtitle;
  final IconData icon;
  list(this.title, this.subtitle, this.icon);
}

class Searchpage extends StatelessWidget {
  Searchpage({super.key});
  List<list> lists = [
    list('الرئيسية', 'هذه الصفحة الرئيسية', Icons.home),
    list('الاعدادات', 'هذه صفحة الاعدادات', Icons.settings),
    list('الحساب', 'هذه صفحة الحساب', Icons.account_box),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          actions: [
            PopupMenuButton(
                itemBuilder: (context) => [
                      PopupMenuItem(
                        child: Text('مساعدة'),
                        onTap: () {},
                      )
                    ]
            )
          ],
        ),
        drawer: Drawer(
          child: ListView(
            children: [
              DrawerHeader(child: Center(child: Text('القائمة الجانبية'))),
              ListTile(
                leading: Icon(Icons.home),
                title: Text('الصفحة الرئيسية'),
                subtitle: Text('هذه الصفحة الرئيسية'),
                onTap: () {
                  print('page home');
                },
              ),
              ListTile(
                leading: Icon(Icons.settings),
                title: Text('صفحة الاعدادات'),
                subtitle: Text('هذه صفحة الاعدادات'),
                onTap: () {
                  print('page setting');
                },
              ),
              ListTile(
                leading: Icon(Icons.account_box),
                title: Text('صفحة الحساب'),
                subtitle: Text('هذه صفحة الحساب'),
                onTap: () {
                  print('page account');
                },
              ),
            ],
          ),
        ),
        body: ListView.builder(
            itemCount: lists.length,
            itemBuilder: (context, index) {
              return ListTile(
                leading: Icon(lists[index].icon),
                title: Text(lists[index].title),
                subtitle: Text(lists[index].subtitle),
                onTap: () {
                  print(lists[index].title);
                },
              );
            }));
  }
}
