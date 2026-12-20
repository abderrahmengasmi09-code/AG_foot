import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/state/app_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات والحساب')),
      body: ListView(
        children: [
          // بطاقة الحساب
          Card(
            margin: const EdgeInsets.all(12),
            elevation: 0,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(radius: 26, child: Icon(s.isGuest ? Icons.person_outline : Icons.person)),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.isGuest ? 'زائر' : s.userName ?? '',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text(s.isGuest ? 'سجّل الدخول لمزامنة مفضلتك' : 'الحساب متصل',
                            style: TextStyle(color: Theme.of(context).hintColor, fontSize: 12)),
                      ],
                    ),
                  ),
                  FilledButton(
                    onPressed: s.isGuest ? () => _authSheet(context) : s.signOut,
                    child: Text(s.isGuest ? 'دخول' : 'خروج'),
                  ),
                ],
              ),
            ),
          ),
          const _Header('الإشعارات'),
          SwitchListTile(
            title: const Text('الأهداف'),
            secondary: const Icon(Icons.sports_soccer),
            value: s.notifyGoals,
            onChanged: s.setGoals,
          ),
          SwitchListTile(
            title: const Text('بداية المباراة'),
            secondary: const Icon(Icons.timer_outlined),
            value: s.notifyKickoff,
            onChanged: s.setKickoff,
          ),
          SwitchListTile(
            title: const Text('البطاقات الحمراء'),
            secondary: const Icon(Icons.style, color: Colors.red),
            value: s.notifyRedCards,
            onChanged: s.setRedCards,
          ),
          const _Header('المظهر'),
          SwitchListTile(
            title: const Text('الوضع الليلي'),
            secondary: const Icon(Icons.dark_mode_outlined),
            value: s.themeMode == ThemeMode.dark,
            onChanged: s.setDark,
          ),
          const _Header('الحساب'),
          ListTile(
            leading: const Icon(Icons.edit_outlined),
            title: const Text('تعديل بيانات الحساب'),
            enabled: !s.isGuest,
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('تسجيل الخروج'),
            enabled: !s.isGuest,
            onTap: s.signOut,
          ),
        ],
      ),
    );
  }

  void _authSheet(BuildContext context) {
    final s = context.read<AppState>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + MediaQuery.of(context).viewInsets.bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('تسجيل الدخول', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            const TextField(decoration: InputDecoration(labelText: 'البريد الإلكتروني', border: OutlineInputBorder())),
            const SizedBox(height: 12),
            const TextField(obscureText: true, decoration: InputDecoration(labelText: 'كلمة المرور', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () { s.signInDemo(); Navigator.pop(context); },
                child: const Text('دخول (تجريبي)'),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.g_mobiledata, size: 28),
                onPressed: () { s.signInDemo(); Navigator.pop(context); },
                label: const Text('المتابعة عبر Google'),
              ),
            ),
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('المتابعة كزائر')),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final String t;
  const _Header(this.t);
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
        child: Text(t, style: TextStyle(color: Theme.of(context).hintColor, fontWeight: FontWeight.bold)),
      );
}
