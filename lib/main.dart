import 'package:app/viewmodel/auth_view_model.dart';
import 'package:app/viewmodel/profile_view_model.dart';
import 'package:app/views/home_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'core/supabase_client.dart';
import 'package:app/views/auth/login_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseClientInit.init();
  
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => ProfileViewModel()),
      ],
      child: Consumer<AuthViewModel>(
        builder: (context, value, child) {
          return MaterialApp(
                  title: 'Flutter Demo',
                  theme: ThemeData(
                    colorScheme: ColorScheme.fromSeed(
                      seedColor: Colors.deepPurple,
                      brightness: Brightness.dark,
                    ),
                  ),
      
                home: value.session != null ? HomeView() : LoginView(),
          );
        },
        
      ),
    );
  }
}
