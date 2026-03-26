import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Notifications"),

        actions: [
          IconButton(
              icon: Icon(Icons.delete),
            onPressed: () async {
  bool? confirm = await showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text("Delete all notifications?"),
      content: Text("This action cannot be undone."),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context,false), child: Text("Cancel")),
        TextButton(onPressed: () => Navigator.pop(context,true), child: Text("Delete")),
      ],
    ),
  );

  if (confirm == true) {
    var collection = FirebaseFirestore.instance.collection('notifications');
    var snapshot = await collection.get();
    await Future.wait(snapshot.docs.map((doc) => doc.reference.delete()));
  }
}
          
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
  stream: FirebaseFirestore.instance
      .collection('notifications')
      .orderBy('timestamp', descending: true)
      .snapshots(),
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(child: CircularProgressIndicator());
    }

    if (snapshot.hasError) {
      return const Center(child: Text("Something went wrong"));
    }

    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
      return const Center(child: Text("No Notifications"));
    }

    var docs = snapshot.data!.docs;

    return ListView.builder(
      itemCount: docs.length,
      itemBuilder: (_, i) {
        var data = docs[i].data() as Map<String, dynamic>;
        return ListTile(
          title: Text(data['title'] ?? ""),
          subtitle: Text(data['body'] ?? ""),
          trailing: IconButton(
            onPressed: () => docs[i].reference.delete(),
            icon: const Icon(Icons.delete),
          ),
        );
      },
    );
  },
),
    );
}
}