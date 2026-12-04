import 'package:material_ui/material_ui.dart' hide BackButton;
import 'package:windenergy/features/domain/entities/telemetry.dart';
import 'package:windenergy/features/domain/entities/turbine.dart';
import 'package:windenergy/features/ui/core/themes/default.dart';
import 'package:windenergy/features/ui/core/widget/Custom_text_form_field.dart';
import 'package:windenergy/features/ui/core/widget/custom_buttons.dart';
import 'package:windenergy/features/ui/core/widget/custom_form_label.dart';
import 'package:windenergy/features/ui/core/widget/custom_text_button.dart';
import 'package:windenergy/features/ui/core/widget/headers.dart';
import 'package:windenergy/features/ui/core/widget/hint_label.dart';
import 'package:windenergy/features/ui/core/widget/logo.dart';
import 'package:windenergy/features/ui/core/widget/term_validation.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DefaultColors.background,
      body: loading ? _buildLoader() : _buildForm(),
    );
  }
}

Widget _buildLoader() {
  return Center(
    child: SizedBox(
      height: 22,
      width: 22,
      child: CircularProgressIndicator(
        strokeWidth: 2.5,
        color: DefaultColors.accent,
      ),
    ),
  );
}

Widget _buildForm() {
  return LayoutBuilder(
    builder: (context, constraints) {
      return SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 40, 32, 24),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight - 72),
          child: Form(
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BackButton(),
                  const SizedBox(height: 16),
                  Header2(text: "New account"),
                  const SizedBox(height: 16),
                  HintLabel1(
                    text: "A few pieces of informations are all it takes to monitor your wind turbines.",
                  ),
                  const SizedBox(height: 32),
                  CustomFormLabel(text: "Full name"),
                  const SizedBox(height: 6),
                  StringFormFild(hintText: "First and family name"),
                  const SizedBox(height: 20),
                  CustomFormLabel(text: "E-mail"),
                  const SizedBox(height: 6),
                  EmailFormField(),
                  const SizedBox(height: 20),
                  CustomFormLabel(text: "Password"),
                  const SizedBox(height: 6),
                  PasswordFormField(),
                  const SizedBox(height: 20),
                  CustomFormLabel(text: "Confirm password"),
                  const SizedBox(height: 6),
                  PasswordFormField(),

                  const SizedBox(height: 8),
                  TermValidation(onTap: (accepted) {}),

                  Expanded(child: SizedBox()),
                  CustomFilledButton(
                    text: "Create my accound",
                    onPressed: () {},
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "You already have an account?",
                        style: TextStyle(
                          fontSize: 14,
                          color: DefaultColors.muted,
                        ),
                      ),
                      const SizedBox(width: 6),
                      CustomTextButton(text: "Sign-Up", onPressed: () {}),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
