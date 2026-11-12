import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/view_models/mpesa_import_view_model.dart';

class PdfPasswordField extends StatefulWidget {
  const PdfPasswordField({super.key});

  @override
  State<PdfPasswordField> createState() => _PdfPasswordFieldState();
}

class _PdfPasswordFieldState extends State<PdfPasswordField> {
  final TextEditingController _passwordController = TextEditingController();

  bool _isObscured = true;

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Consumer<MpesaImportViewModel>(
      builder: (context, provider, child) {
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            border: Border.all(
              color: Colors.grey,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        children: const [
                          TextSpan(text: 'Statement Encryption\nPassword'),
                        ],
                      ),
                    ),
                  ),
        
                  const SizedBox(width: 8),
        
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: 10,
                        ),
                        children: [
                          TextSpan(
                            text: '* ',
                            style: TextStyle(
                              color: theme.colorScheme.error,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const TextSpan(
                            text: 'Safaricom ID / Passport / National ID '
                                'or Custom PIN',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
        
              const SizedBox(height: 8),
        
              SizedBox(
                height: 38,
                child: TextField(
                  onChanged: provider.setPassword,
                  controller: _passwordController,
                  obscureText: _isObscured,
                  style: theme.textTheme.bodySmall,
                  decoration: InputDecoration(
                    hintText: 'Enter statement password',
                    prefixIcon: const Icon(
                      Icons.key_outlined,
                      size: 16,
                    ),
                    suffixIcon: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {
                        setState(() {
                          _isObscured = !_isObscured;
                        });
                      },
                      icon: Icon(
                        _isObscured
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        size: 16,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(2),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(2),
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                      ),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    isDense: true,
                  ),
                ),
              ),
        
              const SizedBox(height: 8),
        
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Passphrase stored securely in volatile session memory only.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: 10,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),
        
                  Text(
                    'Forgot PIN format?',
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontSize: 10,
                      color: Colors.green.shade800,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }
    );
  }
}