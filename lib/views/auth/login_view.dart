import 'package:app/viewmodel/auth_view_model.dart';
import 'package:app/views/auth/register_view.dart';
import 'package:app/views/home_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<AuthViewModel>(context);
    final emailController = TextEditingController();
    final passwordCpntroller = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text('Accedi'),
      ),
      body: vm.isLoading ? const Center(
        child: CircularProgressIndicator(),
      ) :
      Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Email
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: 'Email'),
            ),
            // Password
            TextField(
              controller: passwordCpntroller,
              decoration: InputDecoration(labelText: 'Password'),
            ),
            // Pulsanti
            ElevatedButton(
              onPressed: () async {
                await vm.login(emailController.text, passwordCpntroller.text);
                if (vm.session != null) {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeView()));
                }
              }, 
              child: Text('Accedi')
            ),
            TextButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => RegisterView()));
              }, 
              child: Text('Non hai un account? Registrati!')
            )
          ],
        ),
      ),
    );
  }
}