import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_bor_task/core/constants/text_formatter_extension.dart';
import 'package:test_bor_task/core/router/routes.dart';
import 'package:test_bor_task/features/auth/presentation/bloc/login_bloc/login_bloc.dart';

class PhoneNumberPage extends StatefulWidget {
  const PhoneNumberPage({super.key});

  @override
  State<PhoneNumberPage> createState() => _PhoneNumberPageState();
}

class _PhoneNumberPageState extends State<PhoneNumberPage> {
  final TextEditingController _phoneNumberController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _phoneNumberController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<LoginBloc, LoginState>(
        listenWhen: (previous, current) => current.maybeWhen(
          otp: () => true,
          error: (_) => true,
          orElse: () => false,
        ),
        listener: (context, state) {
          state.maybeWhen(
            otp: () {
              final phone = _phoneNumberController.text
                  .replaceAll(' ', '')
                  .replaceAll('(', '')
                  .replaceAll(')', '');
              if (!context.mounted) return;
              OtpPageRoute(phoneNumber: phone).go(context);
            },
            error: (message) {
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(message),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: Colors.red.shade700,
                ),
              );
            },
            orElse: () {},
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: _phoneNumberController,
                focusNode: _focusNode,
                onTapOutside: (v) {
                  _focusNode.unfocus();
                },
                keyboardType: TextInputType.phone,
                inputFormatters: [PhoneNumberFormatter()],
                decoration: InputDecoration(
                  prefixText: '+998 ',
                  prefixStyle: TextStyle(color: Colors.black, fontSize: 16),
                  hintStyle: TextStyle(color: Colors.grey),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Colors.grey.shade400,
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.red, width: 1.5),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.red, width: 2),
                  ),
                ),
                onChanged: (value) {},
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24,horizontal: 24),
        child: OutlinedButton(
          onPressed: () {
            final raw = _phoneNumberController.text
                .replaceAll(' ', '')
                .replaceAll('(', '')
                .replaceAll(')', '');
            final phone = raw.replaceAll(RegExp(r'\D'), '');
            if (phone.isEmpty || phone.length != 9) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Please enter a valid phone number (e.g. 91 243 55 19)',
                  ),
                  behavior: SnackBarBehavior.floating,
                ),
              );
              return;
            }
            context.read<LoginBloc>().add(
              LoginEvent.requestForCode(phoneNumber: phone),
            );
          },
          child: Text('Send OTP'),
        ),
      ),
    );
  }
}
