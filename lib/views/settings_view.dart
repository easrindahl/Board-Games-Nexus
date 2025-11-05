import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:team4_group_project/models/user_handler.dart';
import 'package:team4_group_project/models/user_service.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _toolController = TextEditingController();
  List<String> _tools = [];
  final TextEditingController _bioController = TextEditingController(); 
  final TextEditingController _addressController = TextEditingController(); 
  bool _loading = false;
  File? _photoFile;
  bool _uploadingPhoto = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _toolController.dispose();
    _bioController.dispose(); 
    _addressController.dispose(); 
    super.dispose();
  }

  Future<void> _save(String userId) async {
    if (!_formKey.currentState!.validate()) return;
    final newName = _nameController.text.trim();
    final newPhone = _phoneController.text.trim();
    final newBio = _bioController.text.trim(); 
    final newAddress = _addressController.text.trim(); 
    setState(() => _loading = true);
    try {
      await UserService.updateUser(userId, {
        'name': newName,
        'phone': newPhone,
        'bio': newBio,
        'address': newAddress,
        'tools': _tools,
        });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile updated')));
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error updating profile: $e')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _pickAndUploadPhoto(String userId) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.camera, maxWidth: 1200, imageQuality: 80);
    if (picked == null) return;
    setState(() {
      _photoFile = File(picked.path);
      _uploadingPhoto = true;
    });

    try {
      final ref = FirebaseStorage.instance.ref().child('users/$userId/profile.jpg');
      final uploadTask = ref.putFile(_photoFile!);
      await uploadTask;
      final url = await ref.getDownloadURL();
      await UserService.updateUser(userId, {'photoUrl': url});
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile photo updated')));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error uploading photo: $e')));
    } finally {
      if (mounted) setState(() => _uploadingPhoto = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
          tooltip: 'Back',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: StreamBuilder<UserModel?>(
          stream: UserService.currentUser,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (!snapshot.hasData || snapshot.data == null) {
              return const Center(child: Text('No user data available'));
            }

            final user = snapshot.data!;
            // initialize the controllers if empty (so we don't override while editing)
            if (_nameController.text.isEmpty) _nameController.text = user.name;
            if (_phoneController.text.isEmpty) _phoneController.text = user.phone;
            if (_bioController.text.isEmpty) _bioController.text = user.bio;
            if (_addressController.text.isEmpty) _addressController.text = user.address;
            if (_tools.isEmpty) _tools = List<String>.from(user.tools ?? []);

            return Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile picture + title
                  Row(
                    children: [
                      Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          CircleAvatar(
                            radius: 40,
                            backgroundImage: _photoFile != null
                                ? FileImage(_photoFile!) as ImageProvider
                                : (user.photoUrl.isNotEmpty ? NetworkImage(user.photoUrl) : null),
                            child: (user.photoUrl.isEmpty && _photoFile == null)
                                ? Text(
                                    user.name.isNotEmpty ? user.name[0].toUpperCase() : 'U',
                                    style: const TextStyle(fontSize: 28),
                                  )
                                : null,
                          ),
                          FloatingActionButton.small(
                            heroTag: 'pickPhoto',
                            onPressed: _uploadingPhoto ? null : () => _pickAndUploadPhoto(user.id),
                            child: _uploadingPhoto ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.camera_alt),
                          ),
                        ],
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          'Edit your profile',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(labelText: 'Name'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter a name' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _phoneController,
                    decoration: const InputDecoration(labelText: 'Enter your Phone Number'),
                    keyboardType: TextInputType.phone,
                    validator: (v) {
                      if (v == null) return null;
                      final t = v.trim();
                      // allow empty phone, otherwise require at least 7 digits
                      if (t.isEmpty) return null;
                      final digits = t.replaceAll(RegExp(r'[^0-9]'), '');
                      return digits.length < 7 ? 'Please enter a valid phone number' : null;
                    },
                  ),
                  TextFormField(
                    controller: _addressController,
                    decoration: const InputDecoration(labelText: 'Enter your Address'),
                    validator:(v) {
                      // address may be empty; no strict validation required
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: _bioController,
                    decoration: const InputDecoration(labelText: 'Enter your Bio'),
                    validator: (v) {
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  // Tools input: add a single tool at a time
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _toolController,
                          decoration: const InputDecoration(labelText: 'Add tool (press + to add)'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () {
                          final t = _toolController.text.trim();
                          if (t.isEmpty) return;
                          if (!_tools.contains(t)) {
                            setState(() => _tools.add(t));
                          }
                          _toolController.clear();
                        },
                        tooltip: 'Add tool',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (_tools.isNotEmpty) ...[
                    Wrap(
                      spacing: 8,
                      children: _tools.map((tool) => Chip(
                        label: Text(tool),
                        onDeleted: () => setState(() => _tools.remove(tool)),
                      )).toList(),
                    ),
                    const SizedBox(height: 16),
                  ],
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: _loading ? null : () => Navigator.of(context).pop(),
                        child: const Text('Cancel'),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: _loading ? null : () => _save(user.id),
                        child: _loading ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('Save'),
                      ),
                    ],
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
