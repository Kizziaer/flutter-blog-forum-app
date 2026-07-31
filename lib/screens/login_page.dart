import 'package:flutter/material.dart';
import 'package:blog_forum/services/auth_service.dart';
import 'package:blog_forum/screens/home_page.dart';
import 'package:blog_forum/screens/register_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();

}

class _LoginPageState extends State<LoginPage> {
  
  final AuthService authService = AuthService();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
void dispose() {
  emailController.dispose();
  passwordController.dispose();
  super.dispose();
}
  
    @override
Future<void> login() async {
  try {
    await authService.login(
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
    );

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const HomePage(),
      ),
    );
  } on AuthException catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(e.message),
      ),
    );
  } catch (_) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Something went wrong.'),
      ),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
          child: 
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
            children: [
            Text('ConnectHub',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40,),
            const Text(
                'Welcome Back!',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
              ),
            SizedBox(height: 12,),
            const Text('Sign in to continue'),
            TextField(
              controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'Email Address'
                ),
              ),

            const SizedBox(height: 15,),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password '
              ),
            ),
            const SizedBox(height: 20,),
            SizedBox(
              width: 150,
              child: ElevatedButton(
                onPressed: login,
                child: 
                Text('Login'),
            ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Don't have an account?"),
                const SizedBox(width: 4,),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                    MaterialPageRoute(
                        builder: (context) => const RegisterPage(),
                    ),
                  );
                },
                child: const Text('Register'),
                ), 
              ],
            ),
            ],),
          ),
        ),
      );
  }

}