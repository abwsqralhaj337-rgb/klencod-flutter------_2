
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const QuranPlansApp());
}

class QuranPlansApp extends StatelessWidget {
  const QuranPlansApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'خطط القرآن الكريم',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF087A55),
        ),
        fontFamily: 'Arial',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F8F6),
        appBar: AppBar(
          backgroundColor: const Color(0xFF087A55),
          foregroundColor: Colors.white,
          title: const Text(
            'خطط القرآن الكريم',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFF087A55),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'رحلتك مع القرآن الكريم',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'أنشئ خطتك الخاصة للحفظ والمراجعة، '
                    'وتابع تقدمك يومًا بعد يوم.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      height: 1.7,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'ابدأ رحلتك',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            _HomeCard(
              icon: Icons.add_circle_outline,
              title: 'إنشاء خطة جديدة',
              subtitle: 'حدد السور والمدة وأيام الحفظ',
              onTap: () {},
            ),
            _HomeCard(
              icon: Icons.calendar_month,
              title: 'جدول الحفظ والمراجعة',
              subtitle: 'تابع مهامك اليومية',
              onTap: () {},
            ),
            _HomeCard(
              icon: Icons.trending_up,
              title: 'متابعة الإنجاز',
              subtitle: 'اعرف تقدمك وما تبقى لك',
              onTap: () {},
            ),
            _HomeCard(
              icon: Icons.menu_book,
              title: 'سجل الحفظ والمراجعة',
              subtitle: 'راجع سجل إنجازاتك',
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _HomeCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 1,
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(14),
        leading: Icon(
          icon,
          color: const Color(0xFF087A55),
          size: 32,
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(subtitle),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 17),
      ),
    );
  }
}
