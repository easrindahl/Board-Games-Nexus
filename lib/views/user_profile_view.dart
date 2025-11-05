import 'package:flutter/material.dart';
import 'package:team4_group_project/models/user_handler.dart';
import 'package:team4_group_project/models/user_service.dart';

class UserProfileSectionView extends StatefulWidget {
  const UserProfileSectionView({super.key});

  @override
  State<UserProfileSectionView> createState() => _UserProfileSectionViewState();
}

class _UserProfileSectionViewState extends State<UserProfileSectionView> {
  final _formKey = GlobalKey<FormState>();

  String _id = '';
  String _name = '';
  String _bio = '';
  String _address = '';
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
        'address': _address,
        'phone': _phone,
        'photoUrl': _photoUrl,
        'tools': _tools,
        'games': _games,
      });
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Profile saved')));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error saving profile: $e')));
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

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

        if (_id.isEmpty) {
          _id = user.id;
          _name = user.name;
          _bio = user.bio;
          _address = user.address;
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
                                setState(() {
                                  _id = user.id;
                                  _name = user.name;
                                  _bio = user.bio;
                                  _address = user.address;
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
