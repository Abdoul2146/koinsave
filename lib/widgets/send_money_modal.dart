import 'package:flutter/material.dart';
import 'widgets.dart';

class SendMoneyModal extends StatefulWidget {
  const SendMoneyModal({super.key});

  @override
  State<SendMoneyModal> createState() => _SendMoneyModalState();
}

class _SendMoneyModalState extends State<SendMoneyModal> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _recipientController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();

  // Task 3: Loading state management
  bool _isLoading = false;

  @override
  void dispose() {
    _recipientController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _submitTransaction() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // --- Mock API Call Simulation ---
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        setState(() {
          _isLoading = false;
        });

        if (_recipientController.text.toLowerCase().contains('error')) {
          _showStatusNotification(isSuccess: false);
        } else {
          _showStatusNotification(isSuccess: true);
          Navigator.of(context).pop();
        }
      }
    }
  }

  // Function to show the persistent status banners (Task 3)
  void _showStatusNotification({
    required bool isSuccess,
    String? customMessage,
  }) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.showSnackBar(
      SnackBar(
        content: StatusBanner(
          isSuccess: isSuccess,
          message:
              customMessage ??
              (isSuccess
                  ? 'Success! \$${_amountController.text} sent to @${_recipientController.text.split('@').first}.'
                  : 'Invalid Receiver ID. Please try again.'),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // This padding ensures the modal shifts up when the keyboard appears.
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.8,
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(25.0, 10.0, 25.0, 30.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                // Drag handle (Recreated from image)
                Center(
                  child: Container(
                    width: 40,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 15),

                // Header and Close Button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Send Money',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: koinsaveDarkGray,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: koinsaveDarkGray),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                const SizedBox(height: 25),

                // Recipient Field
                buildLabel('To: Receiver ID / Email'),
                buildInputField(
                  controller: _recipientController,
                  hint: 'Enter user ID or email address',
                  icon: Icons.person_outline,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Receiver ID or Email is required.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Amount Field
                buildLabel('Amount'),
                buildInputField(
                  controller: _amountController,
                  // The amount field in the image shows '$ 0.00' as the hint text
                  hint: '\$ 0.00',
                  icon: Icons.attach_money,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  validator: (value) {
                    final amount = double.tryParse(value ?? '');
                    if (amount == null || amount <= 0) {
                      return 'Please enter a valid amount.';
                    }
                    // A proper implementation would check the actual user balance here.
                    return null;
                  },
                ),

                const SizedBox(height: 40),

                // Send Money Button
                ElevatedButton(
                  onPressed: _isLoading ? null : _submitTransaction,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: koinsaveGreen,
                    minimumSize: const Size(double.infinity, 56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 3,
                          ),
                        )
                      : const Text(
                          'Send Money',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --- Status Banner Widget (To match the persistent notifications in the image) ---
class StatusBanner extends StatelessWidget {
  final bool isSuccess;
  final String message;

  const StatusBanner({
    super.key,
    required this.isSuccess,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: isSuccess
            ? const Color(0xFF00C853)
            : const Color(0xFFD32F2F), // Green or Red
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Row(
        children: [
          Icon(
            isSuccess ? Icons.check_circle_outline : Icons.error_outline,
            color: Colors.white,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
