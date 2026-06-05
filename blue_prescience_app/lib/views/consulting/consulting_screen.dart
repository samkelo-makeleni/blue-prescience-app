import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/consulting/consulting_viewmodel.dart';
import '../../shared/components/app_bar_widget.dart';

class ConsultingScreen extends StatefulWidget {
  @override
  State<ConsultingScreen> createState() => _ConsultingScreenState();
}

class _ConsultingScreenState extends State<ConsultingScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<ConsultingViewModel>(context);

    return Scaffold(
      appBar: const AppBarWidget(title: 'Instant Consulting'),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: vm.messages.length,
              itemBuilder: (context, index) {
                final message = vm.messages[index];
                return Align(
                  alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 6),
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: message.isUser ? Theme.of(context).colorScheme.secondary : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Text(message.message),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Ask a question about finance, compliance or audit readiness',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () {
                    final text = _controller.text.trim();
                    if (text.isNotEmpty) {
                      vm.sendMessage(text);
                      _controller.clear();
                    }
                  },
                  child: Text('Send'),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: 16, left: 16, right: 16),
            child: ElevatedButton.icon(
              icon: Icon(Icons.video_call),
              label: Text('Escalate to Consultant'),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Consultant escalation flow placeholder')),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
