import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/components/app_bar_widget.dart';

class EvaluatePage extends StatefulWidget {
  const EvaluatePage({super.key});

  @override
  State<EvaluatePage> createState() => _EvaluatePageState();
}

class _EvaluatePageState extends State<EvaluatePage> {
  final _formKey = GlobalKey<FormState>();
  final _schoolNameController = TextEditingController();
  final _schoolAddressController = TextEditingController();
  final _schoolNumberController = TextEditingController();
  final _contactPersonController = TextEditingController();
  final _mscNumberController = TextEditingController();
  int _selectedFileCount = 0;

  @override
  void dispose() {
    _schoolNameController.dispose();
    _schoolAddressController.dispose();
    _schoolNumberController.dispose();
    _contactPersonController.dispose();
    _mscNumberController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Evaluation form submitted successfully.')),
      );
      // TODO: connect to evaluation submission workflow.
    }
  }

  void _browseFiles() {
    setState(() {
      _selectedFileCount = 1;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('File upload placeholder enabled.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(title: 'Evaluate'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Evaluation', style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Text(
                'Complete the form below to start your financial evaluation. All fields are required.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 32),
              _buildTextField(
                controller: _schoolNameController,
                label: 'School Name',
                hintText: 'Enter your school name',
              ),
              const SizedBox(height: 20),
              _buildTextField(
                controller: _schoolAddressController,
                label: 'School Address',
                hintText: 'Enter your school address',
              ),
              const SizedBox(height: 20),
              _buildTextField(
                controller: _schoolNumberController,
                label: 'School Number',
                hintText: 'Enter your school number',
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 20),
              _buildTextField(
                controller: _contactPersonController,
                label: 'Contact Person',
                hintText: 'Enter the contact person',
              ),
              const SizedBox(height: 20),
              _buildTextField(
                controller: _mscNumberController,
                label: 'MSC Number',
                hintText: 'Enter your MSC number',
              ),
              const SizedBox(height: 32),
              Text('Upload Financial Statements', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),
              GestureDetector(
                onTap: _browseFiles,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade300, width: 1.5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Icon(Icons.cloud_upload_outlined, size: 34, color: AppColors.primary),
                      const SizedBox(height: 12),
                      Text('Drag & Drop Files Here', style: Theme.of(context).textTheme.bodyLarge),
                      const SizedBox(height: 6),
                      Text('or Browse Files', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.primary)),
                      const SizedBox(height: 14),
                      Text('$_selectedFileCount of 10 files selected', style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(180, 52),
                  backgroundColor: AppColors.primary,
                ),
                onPressed: _submitForm,
                child: const Text('SUBMIT FORM', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: '$label (required)',
        hintText: hintText,
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter $label.';
        }
        return null;
      },
    );
  }
}
