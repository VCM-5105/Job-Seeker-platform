import 'package:flutter/material.dart';
import '../../../shared/repository/in_memory_store.dart';
import '../../../shared/models/message.dart';
import 'dart:math';

class ChatScreen extends StatefulWidget {
  final String from;
  final String to;
  const ChatScreen({required this.from, required this.to});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final store = InMemoryStore();
  final ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final chat = store.getChat(widget.from, widget.to);

    return Scaffold(
      appBar: AppBar(title: const Text("Chat")),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: chat.map((m) => ListTile(
                title: Text(m.text),
                subtitle: Text(m.from),
              )).toList(),
            ),
          ),
          Row(
            children: [
              Expanded(child: TextField(controller: ctrl)),
              IconButton(
                icon: const Icon(Icons.send),
                onPressed: () {
                  store.sendMessage(
                    Message(
                      messageId: Random().nextInt(9999).toString(),
                      from: widget.from,
                      to: widget.to,
                      text: ctrl.text,
                      timestamp: DateTime.now(),
                    ),
                  );
                  ctrl.clear();
                  setState(() {});
                },
              )
            ],
          )
        ],
      ),
    );
  }
}
