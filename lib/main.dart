import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ======================
// APP PRINCIPALE
// ======================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CV Étudiant',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF065F46), // Vert foncé
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const CVPage(),
    );
  }
}

// ======================
// PAGE PRINCIPALE
// ======================
class CVPage extends StatelessWidget {
  const CVPage({super.key});

  final Color primary = const Color(0xFF065F46);
  final Color secondary = const Color(0xFF10B981);
  final Color background = const Color(0xFFF8FAFC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // ===== HEADER =====
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primary, secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 50, horizontal: 20),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 65,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, size: 70, color: primary),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      CVData.fullName,
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      CVData.title,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
            _buildCard(child: _buildContact()),
            const SizedBox(height: 20),
            _buildCard(child: _buildAbout()),
            const SizedBox(height: 20),
            _buildCard(child: _buildSkills()),
            const SizedBox(height: 20),
            _buildCard(child: _buildExperience()),
            const SizedBox(height: 20),
            _buildCard(child: _buildEducation()),
            const SizedBox(height: 20),
            _buildCard(child: _buildLanguages()),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // ======================
  // SECTIONS
  // ======================
  Widget _buildContact() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle("Contact"),
          _contactItem(Icons.email, CVData.email),
          _contactItem(Icons.phone, CVData.phone),
          _contactItem(Icons.location_on, CVData.location),
          _contactItem(Icons.link, CVData.linkedin),
        ],
      );

  Widget _buildAbout() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle("À propos"),
          const SizedBox(height: 12),
          Text(
            CVData.about,
            style: TextStyle(
              fontSize: 16,
              height: 1.6,
              color: Colors.grey[700],
            ),
          ),
        ],
      );

  Widget _buildSkills() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle("Compétences"),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: CVData.skills.map(_skillChip).toList(),
          ),
        ],
      );

  Widget _buildExperience() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle("Expérience"),
          ...CVData.experiences.map(
            (e) => _experienceCard(
              e["title"]!,
              e["company"]!,
              e["period"]!,
              e["description"]!,
            ),
          ),
        ],
      );

  Widget _buildEducation() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle("Formation"),
          _educationCard(
            CVData.school,
            CVData.degree,
            CVData.educationPeriod,
          ),
        ],
      );

  Widget _buildLanguages() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle("Langues"),
          ...CVData.languages.entries
              .map((e) => _languageItem(e.key, e.value)),
        ],
      );

  // ======================
  // WIDGETS UTILITAIRES
  // ======================
  Widget _buildCard({required Widget child}) => Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: child,
      );

  Widget _sectionTitle(String title) => Row(
        children: [
          Container(
            width: 5,
            height: 28,
            decoration: BoxDecoration(
              color: primary,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const SizedBox(width: 14),
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
        ],
      );

  Widget _contactItem(IconData icon, String text) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(icon, color: primary),
            const SizedBox(width: 14),
            Expanded(child: Text(text)),
          ],
        ),
      );

  Widget _skillChip(String skill) => Chip(
        backgroundColor: primary,
        label: Text(skill,
            style: const TextStyle(color: Colors.white)),
      );

  Widget _experienceCard(
    String title,
    String company,
    String period,
    String description,
  ) =>
      Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style:
                    const TextStyle(fontWeight: FontWeight.bold)),
            Text(company),
            Text(period,
                style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 6),
            Text(description),
          ],
        ),
      );

  Widget _educationCard(
          String school, String degree, String period) =>
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(degree,
              style:
                  const TextStyle(fontWeight: FontWeight.bold)),
          Text(school),
          Text(period,
              style: const TextStyle(color: Colors.grey)),
        ],
      );

  Widget _languageItem(String lang, String level) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(lang),
            Text(level, style: TextStyle(color: primary)),
          ],
        ),
      );
}

// ======================
// DONNÉES DU CV
// ======================
class CVData {
  static const String fullName = "Rooslyn Jean Marie";
  static const String title = "Étudiant en sciences informatiques";

  static const String email = "rooslyn.jeanmarie@email.com";
  static const String phone = "+509 482 485 63";
  static const String location = "Haïti";
  static const String linkedin = "linkedin.com/in/rooslyn-jean-marie";

  static const String about =
      "Étudiant en sciences informatiques passionné par le développement logiciel, "
      "orienté vers la création de solutions modernes et efficaces.";

  static const List<String> skills = [
    "Flutter",
    "Programmation",
    "Git / GitHub",
  ];

  static const List<Map<String, String>> experiences = [
    {
      "title": "Projet académique",
      "company": "ESIH",
      "period": "2023 - 2024",
      "description":
          "Réalisation de projets académiques en développement logiciel et mobile.",
    },
  ];

  static const String school = "ESIH";
  static const String degree = "Licence en sciences informatiques";
  static const String educationPeriod = "2022 - 2026";

  static const Map<String, String> languages = {
    "Créole": "Langue maternelle",
    "Français": "Intermédiaire",
    "Anglais": "Courant",
  };
}
