import 'package:material_ui/material_ui.dart';
import 'package:windenergy/features/ui/pages/SignUp/signup_page.dart';
import 'package:windenergy/features/ui/pages/signin/signin_page.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "windenergy",
      home: Material(child: SignupPage()),
    ),
  );
}
