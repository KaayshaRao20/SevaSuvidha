import 'package:flutter/material.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reports'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: const [
          ListTile(
            leading: Icon(Icons.picture_as_pdf),
            title: Text('State Report'),
            subtitle: Text('Generate comprehensive report for selected state.'),
            trailing: Icon(Icons.download),
          ),
          ListTile(
            leading: Icon(Icons.picture_as_pdf),
            title: Text('District Report'),
            subtitle: Text('Generate report for specific district issues.'),
            trailing: Icon(Icons.download),
          ),
          ListTile(
            leading: Icon(Icons.picture_as_pdf),
            title: Text('Development Theme Report'),
            subtitle: Text('Generate report categorized by development themes.'),
            trailing: Icon(Icons.download),
          ),
        ],
      ),
    );
  }
}
