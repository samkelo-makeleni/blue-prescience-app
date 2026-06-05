import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/components/app_bar_widget.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Your message has been sent.')),
      );
      _formKey.currentState?.reset();
      _nameController.clear();
      _emailController.clear();
      _subjectController.clear();
      _messageController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(title: 'Contact Us'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('CONTACT US', style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Text('GET IN TOUCH WITH US!', style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: AppColors.success, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text('011 395 5080 | Unit H3 Isando Business Park Cnr Gewel and Hulley Road, Isando', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 32),
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(child: _buildTextField(controller: _nameController, label: 'Name')),
                      const SizedBox(width: 16),
                      Expanded(child: _buildTextField(controller: _emailController, label: 'Email', keyboardType: TextInputType.emailAddress)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(controller: _subjectController, label: 'Subject'),
                  const SizedBox(height: 16),
                  _buildTextField(controller: _messageController, label: 'Message', maxLines: 6),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: _sendMessage,
                      child: const Text('SEND MESSAGE', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: '$label (required)',
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter $label.';
        }
        if (label == 'Email' && !RegExp(r"^[^@\s]+@[^@\s]+\.[^@\s]+").hasMatch(value)) {
          return 'Enter a valid email address.';
        }
        return null;
      },
    );
  }
}
