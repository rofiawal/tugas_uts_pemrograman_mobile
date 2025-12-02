import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/profile.dart';
import '../widgets/info_card.dart';
import '../widgets/skill_item.dart';
import '../logic/theme_cubit.dart';
import '../widgets/hobby_item.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({Key? key}) : super(key: key);

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  final Profile profile = dummyProfile;
  int _selectedIndex = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _selectedIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _showHobbyDetail(Hobby hobby) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: Row(
            children: [
              Icon(hobby.icon, color: Theme.of(context).colorScheme.primary),
              SizedBox(width: 10),
              Text(hobby.nama, style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                hobby.deskripsi,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: 12),
              Text(
                hobby.detail,
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 14),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text("Tutup"),
            ),
          ],
        );
      },
    );
  }

  void _showSkillDetail(Skill skill) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: Row(
            children: [
              Icon(skill.icon, color: skill.color),
              SizedBox(width: 10),
              Text(skill.nama, style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Tingkat Kemahiran: ${(skill.level * 100).toInt()}%",
                style: TextStyle(
                  color: skill.color,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 12),
              Text(
                skill.description,
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 14),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text("Tutup", style: TextStyle(color: skill.color)),
            ),
          ],
        );
      },
    );
  }

  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Tidak bisa membuka $urlString')),
        );
      }
    }
  }

  List<Widget> get _pageViews => [
    _buildProfilView(profile),
    _buildHobiView(profile),
    _buildSkillView(profile),
    _buildKontakView(profile),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profil Mahasiswa"),
        actions: [
          IconButton(
            icon: Icon(
              context.watch<ThemeCubit>().state == ThemeMode.light
                  ? Icons.dark_mode
                  : Icons.light_mode,
            ),
            onPressed: () {
              context.read<ThemeCubit>().toggleTheme();
            },
          ),
        ],
      ),

      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        children: _pageViews,
      ),

      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            activeIcon: Icon(Icons.favorite),
            label: 'Hobi',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.code_outlined),
            activeIcon: Icon(Icons.code),
            label: 'Skill',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.contact_mail_outlined),
            activeIcon: Icon(Icons.contact_mail),
            label: 'Kontak',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Theme.of(context).colorScheme.surface,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        selectedFontSize: 12,
      ),
    );
  }

  Widget _buildProfilView(Profile profile) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("images/banner.jpg"),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(
                      Colors.black.withOpacity(0.4),
                      BlendMode.darken,
                    ),
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
              ),
              Positioned(
                bottom: -50,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 50,
                    backgroundColor: Theme.of(context).colorScheme.surface,
                    child: CircleAvatar(
                      radius: 48,
                      backgroundImage: AssetImage(profile.fotoPath),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 60),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(0, 30 * (1 - value)),
                  child: child,
                ),
              );
            },
            child: Column(
              children: [
                Text(
                  profile.nama,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  "${profile.jurusan} | ${profile.nim}",
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(color: Colors.grey[600]),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(0, 30 * (1 - value)),
                  child: child,
                ),
              );
            },
            child: Chip(
              avatar: Icon(
                Icons.check_circle_outline,
                color: Colors.green.shade700,
                size: 18,
              ),
              label: Text(
                "Status: ${profile.status.name}",
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
              labelStyle: TextStyle(
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ),
          ),

          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(0, 30 * (1 - value)),
                  child: child,
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 24.0,
                horizontal: 24.0,
              ),
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 20.0,
                runSpacing: 10.0,
                children: [
                  IconButton(
                    icon: Icon(FontAwesomeIcons.github, size: 28),
                    onPressed: () => _launchURL('https://github.com/rofiawal'),
                  ),
                  IconButton(
                    icon: Icon(
                      FontAwesomeIcons.linkedin,
                      color: Colors.blue.shade700,
                      size: 28,
                    ),
                    onPressed: () => _launchURL(
                      'https://www.linkedin.com/in/muhammad-rofi-3ab447269?utm_source=share&utm_campaign=share_via&utm_content=profile&utm_medium=android_app',
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      FontAwesomeIcons.facebook,
                      color: Colors.blue.shade800,
                      size: 28,
                    ),
                    onPressed: () => _launchURL(
                      'https://www.facebook.com/share/1Yxtc27koZ/',
                    ),
                  ),
                  IconButton(
                    icon: Icon(FontAwesomeIcons.tiktok, size: 28),
                    onPressed: () => _launchURL(
                      'https://www.tiktok.com/@rofigerrad?_r=1&_t=ZS-91UrgCX5ano',
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      FontAwesomeIcons.instagram,
                      color: Colors.pink,
                      size: 28,
                    ),
                    onPressed: () =>
                        _launchURL('https://instagram.com/rofi_gerrad27'),
                  ),
                ],
              ),
            ),
          ),

          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(0, 30 * (1 - value)),
                  child: child,
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        "Tentang Saya",
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Perkenalkan nama saya Muhammad Rofi Awaluddin. Calon Sarjana Teknik Informatika "
                        "Memiliki ketertarikan besar dalam copywriting dan storytelling "
                        "untuk membangun branding yang kuat. Berorientasi pada detail, mampu bekerja dalam tim, dan "
                        "siap menghasilkan konten berkualitas.",
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.justify,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildHobiView(Profile profile) {
    return ListView.builder(
      key: PageStorageKey('hobi_list'),
      padding: const EdgeInsets.fromLTRB(0, 16, 0, 16),
      itemCount: profile.hobi.length,
      itemBuilder: (context, index) {
        final hobby = profile.hobi[index];
        return HobbyItem(hobby: hobby, onTap: () => _showHobbyDetail(hobby));
      },
    );
  }

  Widget _buildSkillView(Profile profile) {
    return GridView.builder(
      key: PageStorageKey('skill_grid'),
      padding: const EdgeInsets.all(16.0),
      itemCount: profile.skill.length,
      itemBuilder: (context, index) {
        final skill = profile.skill[index];
        return SkillItem(
          skill: profile.skill[index],
          onTap: () => _showSkillDetail(skill),
        );
      },
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 200.0,
        mainAxisExtent: 120.0,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
    );
  }

  Widget _buildKontakView(Profile profile) {
    final String lokasiText = "Bandung, Indonesia";
    final String lokasiUrlQuery = "Bandung+Indonesia";

    return ListView(
      key: PageStorageKey('kontak_list'),
      padding: const EdgeInsets.all(16.0),
      children: [
        Text(
          "Informasi Kontak",
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),

        InfoCard(
          icon: FontAwesomeIcons.envelope,
          text: profile.email,
          onTap: () => _launchURL('mailto:${profile.email}'),
        ),

        InfoCard(
          icon: FontAwesomeIcons.phone,
          text: profile.telepon,
          onTap: () => _launchURL('tel:${profile.telepon}'),
        ),

        InfoCard(
          icon: FontAwesomeIcons.mapPin,
          text: lokasiText,
          onTap: () => _launchURL(
            'https://www.google.com/maps/search/?api=1&query=$lokasiUrlQuery',
          ),
        ),
      ],
    );
  }
}
