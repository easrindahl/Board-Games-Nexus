import 'package:flutter/material.dart';
import 'package:team4_group_project/auth/auth_gate.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:team4_group_project/models/user_model.dart';
import 'package:team4_group_project/services/user_service.dart';
import 'create_event_page.dart';
import 'navigation_shell.dart';
import 'pages/settings_page.dart';
import 'package:provider/provider.dart';
import 'package:team4_group_project/viewmodels/home_viewmodel.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routes: {
        '/createEvent': (context) => const CreateEventPage(),
        '/settings': (context) => const SettingsPage(),
      },
      home: AuthGate(clientId: '', signedIn: const NavigationShell()),
    );
  }
}

class UserHomePage extends StatelessWidget {
  const UserHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My App'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Welcome!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            UserProfileSection(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const CreateEventPage())),
        child: const Icon(Icons.add),
      ),
    );
  }
}

//see profile data for debugging lol
class UserProfileSection extends StatefulWidget {
  const UserProfileSection({super.key});

  @override
  State<UserProfileSection> createState() => _UserProfileSectionState();
}

class _UserProfileSectionState extends State<UserProfileSection> {
  final _formKey = GlobalKey<FormState>();

  String _id = '';
  String _name = '';
  // email is displayed but not editable in this form; we keep it readonly elsewhere
  String _bio = '';
  String _phone = '';
  String _photoUrl = '';
  List<String> _tools = [];
  List<String> _games = [];

  bool _loading = false;

  void _save() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    setState(() => _loading = true);
    try {
      await UserService.updateUser(_id, {
        'name': _name,
        'bio': _bio,
        'phone': _phone,
        'photoUrl': _photoUrl,
        'tools': _tools,
        'games': _games,
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Profile saved')));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error saving profile: $e')));
    } finally {
      setState(() => _loading = false);
    }
  }

  //AI DEVELOPED!!!! Sorry I just wanted to test out fields, saving, and model functions :)
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<UserModel?>(
      stream: UserService.currentUser,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const CircularProgressIndicator();
        }

        if (!snapshot.hasData || snapshot.data == null) {
          return const Column(
            children: [
              Icon(Icons.person, size: 50, color: Colors.grey),
              SizedBox(height: 10),
              Text('No user data available'),
            ],
          );
        }

        final user = snapshot.data!;

        // initialize form fields the first time we receive the user
        if (_id.isEmpty) {
          _id = user.id;
          _name = user.name;
          _bio = user.bio;
          _phone = user.phone;
          _photoUrl = user.photoUrl;
          _tools = user.tools ?? [];
          _games = user.games ?? [];
        }

        return Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundImage: _photoUrl.isNotEmpty
                        ? NetworkImage(_photoUrl)
                        : null,
                    child: _photoUrl.isEmpty
                        ? Text(_name.isNotEmpty ? _name[0].toUpperCase() : 'U')
                        : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    initialValue: _name,
                    decoration: const InputDecoration(labelText: 'Name'),
                    onSaved: (v) => _name = v?.trim() ?? '',
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'Please enter your name'
                        : null,
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    initialValue: _bio,
                    decoration: const InputDecoration(labelText: 'Bio'),
                    onSaved: (v) => _bio = v?.trim() ?? '',
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    initialValue: _phone,
                    decoration: const InputDecoration(labelText: 'Phone'),
                    onSaved: (v) => _phone = v?.trim() ?? '',
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    initialValue: _photoUrl,
                    decoration: const InputDecoration(labelText: 'Photo URL'),
                    onSaved: (v) => _photoUrl = v?.trim() ?? '',
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    initialValue: _tools.join(', '),
                    decoration: const InputDecoration(
                      labelText: 'Tools (comma separated)',
                    ),
                    onSaved: (v) {
                      _tools = v != null && v.trim().isNotEmpty
                          ? v
                                .split(',')
                                .map((e) => e.trim())
                                .where((e) => e.isNotEmpty)
                                .toList()
                          : [];
                    },
                  ),
                  TextFormField(
                    initialValue: _games.join(', '),
                    decoration: const InputDecoration(
                      labelText: 'Games (comma separated)',
                    ),
                    onSaved: (v) {
                      _games = v != null && v.trim().isNotEmpty
                          ? v
                                .split(',')
                                .map((e) => e.trim())
                                .where((e) => e.isNotEmpty)
                                .toList()
                          : [];
                    },
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: _loading
                            ? null
                            : () {
                                // reset form values to current user
                                setState(() {
                                  _id = user.id;
                                  _name = user.name;
                                  _bio = user.bio;
                                  _phone = user.phone;
                                  _photoUrl = user.photoUrl;
                                  _tools = user.tools ?? [];
                                });
                              },
                        child: const Text('Cancel'),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: _loading ? null : _save,
                        child: _loading
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text('Save'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
