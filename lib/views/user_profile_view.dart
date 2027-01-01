import 'dart:io';
import 'package:app/models/user_profile.dart';
import 'package:app/viewmodel/profile_view_model.dart';
import 'package:app/views/widgets/bottom_nav_bar.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class UserProfileView extends StatefulWidget {
  const UserProfileView({super.key});

  @override
  State<UserProfileView> createState() => _UserProfileViewState();
}

class _UserProfileViewState extends State<UserProfileView> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  DateTime? _selectedDate;
  File? _selectedFile;

  @override
  void dispose() {
    _usernameController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    final profileVM = Provider.of<ProfileViewModel>(context, listen: false);
    profileVM.loadUserProfile().then((_) {
      final profile = profileVM.profile;
      if (profile != null) {
        _usernameController.text = profile.username;
        _selectedDate = profile.birthdate;
        setState(() {});
      }
    });
  }

  // Metodo per selezionare un'immagine dalla galleria
  Future<void> _pickImageFromGallery() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (pickedFile != null) {
      setState(() {
        _selectedFile = File(pickedFile.path);
      });
      
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final profileVM = Provider.of<ProfileViewModel>(context);
    final profile = profileVM.profile;

    return Scaffold(
      appBar: AppBar(
        title: Text('Profilo Utente'),
      ),
      body: profileVM.isLoading ? const Center(child: CircularProgressIndicator(),)
        : Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                Center(
                  child: GestureDetector(
                    onTap: _pickImageFromGallery,
                    child: CircleAvatar(
                      radius: 50,
                      backgroundImage: _selectedFile != null ? FileImage(_selectedFile!) : profile?.avatarUrl != null ? NetworkImage(profile!.avatarUrl!) : null,
                      child: profile?.avatarUrl == null ? const Icon(Icons.person, size: 50) : null,
                    ),
                  ),
                ),
                TextFormField(
                  controller: _usernameController,
                  decoration: const InputDecoration(
                    labelText: 'Username', 
                    border: OutlineInputBorder()
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Inserisci uno username';
                    }
                    return null;
                  },
                ),
                ListTile(
                  title: Text(_selectedDate != null ? 'Data di nascita: ${_selectedDate!.toLocal()}'.split(' ')[0] : 'Seleziona la data di nascita'),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: () async {
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: _selectedDate ?? DateTime.now(),
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now(),
                    );
                    if (pickedDate != null && pickedDate != _selectedDate) {
                      setState(() {
                        _selectedDate = pickedDate;
                      });
                    }
                  },
                ),
                ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text('Salva Modifiche'),
                  onPressed: () async {
                    if (_formKey.currentState!.validate() && _selectedDate != null) {
                      final username = _usernameController.text.trim();
                      // Crea un nuovo profilo se non esiste, altrimenti aggiorna quello esistente
                      if (profile == null) {
                        await profileVM.createUserProfile(username, _selectedDate!);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Profilo creato con successo!')
                          ),
                        );
                      }
                      else {
                        final updated = UserProfile(
                          id: profile.id,
                          username: username,
                          birthdate: _selectedDate!,
                          avatarUrl: profile.avatarUrl
                        );
                        await profileVM.updateUserProfile(updated);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Profilo aggiornato con successo!')
                          ),
                        );
                      }
                    }
                  },
                )
              ],
            ),
          ),
        ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 1,
      )
    );
  }
}