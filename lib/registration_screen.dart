
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() =>
      _RegistrationScreenState();
}

class _RegistrationScreenState
    extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  String _name = '';
  String _email = '';
  String _age = '';
  String? _major;

  bool _hidePassword = true;
  bool _acceptedTerms = false;
  bool _autoValidate = false;

  double _experience = 5;

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      setState(() {
        _autoValidate = true;
      });
      return;
    }

    _formKey.currentState!.save();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Registration successful!'),
      ),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Registration Summary'),
        content: SingleChildScrollView(
          child: Text(
            'Full Name: $_name\n'
            'Email: $_email\n'
            'Age: $_age\n'
            'Major: $_major\n'
            'Experience: ${_experience.round()}/10\n'
            'Terms: Accepted\n'
            'Password: Hidden for security',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _reset() {
    setState(() {
      _autoValidate = false;
      _formKey.currentState!.reset();
      _nameController.clear();
      _name = '';
      _email = '';
      _age = '';
      _major = null;
      _acceptedTerms = false;
      _hidePassword = true;
      _experience = 5;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration Form'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            autovalidateMode: _autoValidate
                ? AutovalidateMode.onUserInteraction
                : AutovalidateMode.disabled,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Create Account',
                  style: text.headlineMedium,
                ),

                const SizedBox(height: 8),

                Text(
                  'Please complete all fields.',
                  style: text.bodyMedium,
                ),

                const SizedBox(height: 20),

                // Full name
                GestureDetector(
                  onLongPress: () {
                    _nameController.clear();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Name cleared'),
                      ),
                    );
                  },
                  child: Text(
                    'Full Name (long press here to clear)',
                    style: text.labelLarge,
                  ),
                ),

                const SizedBox(height: 8),

                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null ||
                        value.trim().length < 3) {
                      return 'Enter at least 3 characters';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _name = value!.trim();
                  },
                ),

                const SizedBox(height: 16),

                // Email
                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    final pattern = RegExp(
                      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                    );

                    if (value == null ||
                        !pattern.hasMatch(value.trim())) {
                      return 'Enter a valid email address';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _email = value!.trim();
                  },
                ),

                const SizedBox(height: 16),

                // Password
                TextFormField(
                  obscureText: _hidePassword,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock),
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _hidePassword
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          _hidePassword = !_hidePassword;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.length < 8) {
                      return 'Password must be at least 8 characters';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Age
                TextFormField(
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  decoration: const InputDecoration(
                    labelText: 'Age',
                    prefixIcon: Icon(Icons.calendar_today),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    final age = int.tryParse(value ?? '');

                    if (age == null || age < 1 || age > 120) {
                      return 'Enter a valid age';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _age = value!;
                  },
                ),

                const SizedBox(height: 16),

                // Major
                DropdownButtonFormField<String>(
                  initialValue: null,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Major',
                    prefixIcon: Icon(Icons.school),
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'Computer Science',
                      child: Text('Computer Science'),
                    ),
                    DropdownMenuItem(
                      value: 'Information Technology',
                      child: Text('Information Technology'),
                    ),
                    DropdownMenuItem(
                      value: 'Engineering',
                      child: Text('Engineering'),
                    ),
                    DropdownMenuItem(
                      value: 'Business',
                      child: Text('Business'),
                    ),
                    DropdownMenuItem(
                      value: 'Other',
                      child: Text('Other'),
                    ),
                  ],
                  onChanged: (value) {
                    _major = value;
                  },
                  validator: (value) {
                    if (value == null) {
                      return 'Please select your major';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _major = value;
                  },
                ),

                const SizedBox(height: 20),

                // Experience slider
                Text(
                  'Experience Level: ${_experience.round()}/10',
                  style: text.titleMedium,
                ),

                Slider(
                  value: _experience,
                  min: 0,
                  max: 10,
                  divisions: 10,
                  label: _experience.round().toString(),
                  onChanged: (value) {
                    setState(() {
                      _experience = value;
                    });
                  },
                ),

                // Terms and conditions
                FormField<bool>(
                  initialValue: false,
                  validator: (value) {
                    if (value != true) {
                      return 'You must accept the terms';
                    }
                    return null;
                  },
                  builder: (field) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text(
                            'I accept the terms and conditions',
                          ),
                          value: field.value ?? false,
                          controlAffinity:
                              ListTileControlAffinity.leading,
                          onChanged: (value) {
                            setState(() {
                              _acceptedTerms = value ?? false;
                              field.didChange(_acceptedTerms);
                            });
                          },
                        ),
                        if (field.hasError)
                          Padding(
                            padding: const EdgeInsets.only(left: 12),
                            child: Text(
                              field.errorText!,
                              style: text.bodySmall?.copyWith(
                                color: colors.error,
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 24),

                // Submit and reset buttons
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _submit,
                        icon: const Icon(Icons.check),
                        label: const Text('Submit'),
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.all(16),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _reset,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Reset'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.all(16),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
