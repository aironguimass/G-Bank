import 'package:flutter/material.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: 'Airon Guimarães');
  final _bioController = TextEditingController(text: 'Estudante IPCA');
  final _locationController = TextEditingController(text: 'Braga - Braga');
  final _websiteController = TextEditingController(text: 'aironguimas.dev');

  String _selectedGender = 'Male';
  DateTime _selectedDate = DateTime(2000, 6, 17);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final primary = theme.colorScheme.primary;
    final surface = theme.colorScheme.surface;
    final onSurface = theme.colorScheme.onSurface;
    final cardColor = theme.cardColor;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Editar Perfil'),
        backgroundColor: theme.scaffoldBackgroundColor,
        foregroundColor: onSurface,
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              'Salvar',
              style: TextStyle(color: primary, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),

      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // AVATAR
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundColor: primary.withOpacity(0.15),
                      child: Icon(Icons.person, size: 60, color: primary),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: primary,
                          shape: BoxShape.circle,
                          border: Border.all(color: surface, width: 2),
                        ),
                        child: const Icon(
                          Icons.camera_alt,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              _buildTextField(
                controller: _nameController,
                label: 'Nome Completo',
                icon: Icons.person_outline,
                isDark: isDark,
                validator: (v) =>
                    v?.isEmpty == true ? 'Nome é requerido' : null,
              ),

              const SizedBox(height: 16),

              _buildTextField(
                controller: _bioController,
                label: 'Bio',
                icon: Icons.info_outline,
                isDark: isDark,
                maxLines: 3,
              ),

              const SizedBox(height: 16),

              _buildTextField(
                controller: _locationController,
                label: 'Morada',
                icon: Icons.location_on_outlined,
                isDark: isDark,
              ),

              const SizedBox(height: 16),

              _buildTextField(
                controller: _websiteController,
                label: 'Website',
                icon: Icons.link,
                isDark: isDark,
                keyboardType: TextInputType.url,
              ),

              const SizedBox(height: 24),

              _buildSectionTitle('Detalhes Pessoais', isDark),

              const SizedBox(height: 16),

              // DROPDOWN
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DropdownButtonFormField<String>(
                  initialValue: _selectedGender,
                  dropdownColor: cardColor,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    icon: Icon(Icons.wc, color: onSurface.withOpacity(0.7)),
                  ),
                  items: ['Male', 'Female', 'Other', 'Prefer not to say']
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (v) => setState(() => _selectedGender = v!),
                ),
              ),

              const SizedBox(height: 16),

              // DATE PICKER
              InkWell(
                onTap: () => _selectDate(context),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        color: onSurface.withOpacity(0.7),
                      ),
                      const SizedBox(width: 16),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Data de nascimento',
                            style: TextStyle(
                              fontSize: 12,
                              color: onSurface.withOpacity(0.6),
                            ),
                          ),
                          Text(
                            '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                            style: TextStyle(fontSize: 16, color: onSurface),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required bool isDark,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: isDark ? Colors.grey[800] : Colors.grey[100],
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool isDark) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: isDark ? Colors.white : Colors.black87,
        ),
      ),
    );
  }
}
