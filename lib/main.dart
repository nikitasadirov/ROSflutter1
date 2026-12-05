import 'package:flutter/material.dart';

void main() => runApp(const RegistrationApp());

class RegistrationApp extends StatelessWidget {
  const RegistrationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Регистрация на хакатон',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: const RegistrationPage(),
    );
  }
}

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  static const _languages = ['Dart', 'Python', 'Java', 'C#', 'JavaScript'];
  static const _formats = ['Офлайн', 'Онлайн'];

  // Ответы на вопросы формы
  final _nameController = TextEditingController();
  final _aboutController = TextEditingController();
  bool _isOver14 = false;
  int _guests = 0;
  String _gender = 'М';
  String? _language;
  double _experience = 5;
  bool _needParking = false;
  String _format = 'Офлайн';

  @override
  void dispose() {
    _nameController.dispose();
    _aboutController.dispose();
    super.dispose();
  }

  String _orDash(String text) => text.trim().isEmpty ? '—' : text.trim();

  void _submit() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ваши данные'),
        content: SingleChildScrollView(
          child: Text(
            'ФИО: ${_orDash(_nameController.text)}\n'
            'Есть 14 лет: ${_isOver14 ? 'да' : 'нет'}\n'
            'Гостей: $_guests\n'
            'Пол: $_gender\n'
            'Язык: ${_language ?? 'не выбран'}\n'
            'Опыт: ${_experience.round()} из 10\n'
            'Парковка: ${_needParking ? 'нужна' : 'не нужна'}\n'
            'Формат: $_format\n'
            'О себе: ${_orDash(_aboutController.text)}',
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Регистрация на хакатон')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // 1. ФИО – TextField
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'ФИО',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),

              // 2. Возраст – CheckboxListTile
              CheckboxListTile(
                title: const Text('Мне исполнилось 14 лет'),
                value: _isOver14,
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                onChanged: (value) =>
                    setState(() => _isOver14 = value ?? false),
              ),

              // 3. Гости – счётчик из двух IconButton
              Row(
                children: [
                  const Expanded(child: Text('Сколько гостей возьмёте')),
                  IconButton(
                    icon: const Icon(Icons.remove),
                    onPressed:
                        _guests > 0 ? () => setState(() => _guests--) : null,
                  ),
                  Text('$_guests', style: const TextStyle(fontSize: 18)),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () => setState(() => _guests++),
                  ),
                ],
              ),

              // 4. Пол – Radio внутри RadioGroup
              RadioGroup<String>(
                groupValue: _gender,
                onChanged: (value) => setState(() => _gender = value!),
                child: const Row(
                  children: [
                    Text('Пол:'),
                    Radio<String>(value: 'М'),
                    Text('М'),
                    Radio<String>(value: 'Ж'),
                    Text('Ж'),
                  ],
                ),
              ),
              const SizedBox(height: 8),

              // 5. Любимый язык – DropdownButton
              DropdownButton<String>(
                isExpanded: true,
                hint: const Text('Любимый язык программирования'),
                value: _language,
                items: _languages
                    .map((l) => DropdownMenuItem(value: l, child: Text(l)))
                    .toList(),
                onChanged: (value) => setState(() => _language = value),
              ),
              const SizedBox(height: 16),

              // 6. Опыт – Slider
              Text('Опыт в программировании: ${_experience.round()} из 10'),
              Slider(
                value: _experience,
                min: 1,
                max: 10,
                divisions: 9,
                label: '${_experience.round()}',
                onChanged: (value) => setState(() => _experience = value),
              ),

              // 7. Парковка – SwitchListTile
              SwitchListTile(
                title: const Text('Нужна парковка'),
                value: _needParking,
                contentPadding: EdgeInsets.zero,
                onChanged: (value) => setState(() => _needParking = value),
              ),

              // 8. Формат участия – ChoiceChip
              const Text('Формат участия:'),
              const SizedBox(height: 4),
              Wrap(
                spacing: 8,
                children: _formats
                    .map((f) => ChoiceChip(
                          label: Text(f),
                          selected: _format == f,
                          onSelected: (_) => setState(() => _format = f),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 16),

              // 9. О себе – многострочный TextField
              TextField(
                controller: _aboutController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Немного о себе',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              // Кнопка – показывает все ответы в окне
              FilledButton(
                onPressed: _submit,
                child: const Text('Отправить'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
