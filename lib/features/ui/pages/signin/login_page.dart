import 'package:material_ui/material_ui.dart';
import 'package:windenergy/features/ui/core/themes/default.dart';
import 'package:windenergy/features/ui/core/widget/Custom_text_form_field.dart';
import 'package:windenergy/features/ui/core/widget/custom_buttons.dart';
import 'package:windenergy/features/ui/core/widget/custom_form_label.dart';
import 'package:windenergy/features/ui/core/widget/custom_text_button.dart';
import 'package:windenergy/features/ui/core/widget/headers.dart';
import 'package:windenergy/features/ui/core/widget/hint_label.dart';
import 'package:windenergy/features/ui/core/widget/logo.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 40, 32, 24),
        child: Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Logo(),
              const SizedBox(height: 16),
              Header1(text: "Welcome to windenergy"),
              const SizedBox(height: 16),
              HintLabel1(
                text: "Sign-in to monitor your wind turbines in realtime",
              ),
              const SizedBox(height: 32),
              CustomFormLabel(text: "E-mail"),
              const SizedBox(height: 6),
              EmailFormField(),
              const SizedBox(height: 20),
              CustomFormLabel(text: "Password"),
              const SizedBox(height: 6),
              PasswordFormField(),
              const SizedBox(height: 8),
              CustomTextButton(text: "Recover password", onPressed: () {}),
              Expanded(child: SizedBox()),
              CustomFilledButton(text: "Sign-In", onPressed: () {}),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account?",
                    style: TextStyle(fontSize: 14, color: DefaultColors.muted),
                  ),
                  const SizedBox(width: 6),
                  CustomTextButton(text: "Sign-Up", onPressed: () {}),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
