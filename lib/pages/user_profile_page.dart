import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'change_password_page.dart';
import 'package:provider/provider.dart';
import '../provider/theme_provider.dart';

class UserProfilePage extends StatefulWidget {
  const UserProfilePage({super.key});

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _cityController;

  bool _isEditing = false;
  bool _isLoading = false;
  User? _user;
  Map<String, dynamic>? _userData;

  @override
  void initState() {
    super.initState();
    _user = _auth.currentUser;
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _cityController = TextEditingController();
    _loadUserData();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  Future<void> _loadUserData() async {
    if (!mounted) return; 
    setState(() => _isLoading = true);
    try {
      DocumentSnapshot userDoc =
          await _firestore.collection('users').doc(_user?.uid).get();
      if (!mounted) return;

      if (userDoc.exists) {
        setState(() {
          _userData = userDoc.data() as Map<String, dynamic>;
          _firstNameController.text = _userData?['firstName'] ?? '';
          _lastNameController.text = _userData?['lastName'] ?? '';
          _cityController.text = _userData?['city'] ?? '';
        });
      }
    } catch (e) {
      if (!mounted) return;
      Fluttertoast.showToast(
        msg: 'Erreur de chargement: $e',
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    } finally {
       if (mounted) {
      setState(() => _isLoading = false);}
    }
  }

  Future<void> _updateProfile() async {
    if (_formKey.currentState!.validate()) {
       if (!mounted) return;

      setState(() => _isLoading = true);
      try {
        await _firestore.collection('users').doc(_user?.uid).set({
          'firstName': _firstNameController.text.trim(),
          'lastName': _lastNameController.text.trim(),
          'city': _cityController.text.trim(),
          'email': _user?.email,
          'lastUpdated': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
                if (!mounted) return;

        Fluttertoast.showToast(
          msg: 'Profil mis à jour avec succès',
          backgroundColor: Colors.green,
          textColor: Colors.white,
        );
          if (mounted) {

        setState(() => _isEditing = false);
        await _loadUserData();}
      } catch (e) {
        if (!mounted) return;
        Fluttertoast.showToast(
          
          msg: 'Erreur de mise à jour: $e',
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      } finally {
                if (mounted) {

        setState(() => _isLoading = false);}
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon Profil'),
        centerTitle: true,
        actions: [
          if (!_isEditing)
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => setState(() => _isEditing = true),
            ),
        ],
      ),
      body:
          _isLoading
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundColor:
                          isDarkMode
                              ? theme.colorScheme.surfaceVariant.withOpacity(
                                0.5,
                              )
                              : theme.colorScheme.primaryContainer.withOpacity(
                                0.3,
                              ),
                      backgroundImage:
                          _user?.photoURL != null
                              ? NetworkImage(_user!.photoURL!)
                              : null,
                      child:
                          _user?.photoURL == null
                              ? Icon(
                                Icons.person,
                                size: 60,
                                color:
                                    isDarkMode
                                        ? theme.colorScheme.onSurfaceVariant
                                        : theme.colorScheme.onPrimaryContainer,
                              )
                              : null,
                    ),
                    const SizedBox(height: 16),

                    Text(
                      '${_userData?['firstName'] ?? ''} ${_userData?['lastName'] ?? ''}',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),

                    Text(
                      _user?.email ?? 'email@exemple.com',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                    const SizedBox(height: 8),

                    if (_userData?['city'] != null)
                      Text(
                        _userData!['city'],
                        style: theme.textTheme.bodyMedium,
                      ),
                    const SizedBox(height: 24),

                    if (_isEditing) ...[
                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            TextFormField(
                              controller: _firstNameController,
                              decoration: InputDecoration(
                                labelText: 'Prénom',
                                prefixIcon: const Icon(Icons.person),
                                filled: isDarkMode,
                                fillColor: isDarkMode ? Colors.grey[800] : null,
                              ),
                              validator:
                                  (value) =>
                                      value!.isEmpty ? 'Champ requis' : null,
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _lastNameController,
                              decoration: InputDecoration(
                                labelText: 'Nom',
                                prefixIcon: const Icon(Icons.person_outline),
                                filled: isDarkMode,
                                fillColor: isDarkMode ? Colors.grey[800] : null,
                              ),
                              validator:
                                  (value) =>
                                      value!.isEmpty ? 'Champ requis' : null,
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _cityController,
                              decoration: InputDecoration(
                                labelText: 'Ville',
                                prefixIcon: const Icon(Icons.location_city),
                                filled: isDarkMode,
                                fillColor: isDarkMode ? Colors.grey[800] : null,
                              ),
                            ),
                            const SizedBox(height: 24),
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () {
                                      setState(() => _isEditing = false);
                                      _loadUserData();
                                    },
                                    child: const Text('Annuler'),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: _updateProfile,
                                    child: const Text('Enregistrer'),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ] else ...[
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.edit),
                          label: const Text('Modifier mon profil'),
                          onPressed: () => setState(() => _isEditing = true),
                          style: ElevatedButton.styleFrom(
                            alignment: Alignment.centerLeft,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      Card(
                        elevation: isDarkMode ? 2 : 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: BorderSide(
                            color:
                                isDarkMode
                                    ? Colors.grey[800]!
                                    : Colors.grey[200]!,
                          ),
                        ),
                        child: Column(
                          children: [
                            ListTile(
                              leading: const Icon(Icons.settings),
                              title: const Text('Paramètres'),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (context) => const ChangePasswordPage(),
                                  ),
                                );
                              },
                            ),
                            const Divider(height: 1),
                            SwitchListTile(
                              title: const Text('Mode sombre'),
                              value:
                                  Provider.of<ThemeProvider>(
                                    context,
                                  ).themeMode ==
                                  ThemeMode.dark,
                              onChanged: (value) {
                                Provider.of<ThemeProvider>(
                                  context,
                                  listen: false,
                                ).toggleTheme(value);
                              },
                              secondary: const Icon(Icons.dark_mode),
                            ),
                            const Divider(height: 1),
                            ListTile(
                              leading: const Icon(Icons.logout),
                              title: const Text('Déconnexion'),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () {
                                _auth.signOut();
                                Navigator.pushReplacementNamed(
                                  context,
                                  '/',
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
    );
  }
}