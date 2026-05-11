import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../core/providers/locale_provider.dart';
import '../../core/providers/theme_provider.dart';
import '../../data/repositories/auth_repository.dart';
import '../../routes/app_routes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final authRepo = context.read<AuthRepository>();
    final user = authRepo.currentUser;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Professional Header
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                l10n.profile,
                style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
              ),
              centerTitle: false,
              titlePadding: const EdgeInsetsDirectional.only(start: 20, bottom: 16),
            ),
          ),

          SliverList(
            delegate: SliverChildListDelegate([
              // 1. User Info Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 35,
                      backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
                      child: Icon(Icons.person, size: 40, color: theme.colorScheme.primary),
                    ),
                    const SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user?.displayName ?? l10n.fullName,
                          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          user?.email ?? "Show profile",
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Icon(Icons.arrow_forward_ios, size: 16),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // 2. Settings Sections
              _buildSectionTitle(context, "Settings"),
              _buildProfileTile(
                icon: Icons.person_outline,
                title: "Personal Information",
                onTap: () {},
              ),
              _buildProfileTile(
                icon: Icons.language,
                title: l10n.language,
                trailing: const LanguageDropdown(),
              ),
              _buildProfileTile(
                icon: Icons.notifications_none,
                title: "Notifications",
                onTap: () {},
              ),
              _buildProfileTile(
                icon: Icons.security,
                title: "Login & Security",
                onTap: () {},
              ),

              const Divider(indent: 20, endIndent: 20, height: 40),

              _buildSectionTitle(context, "Hosting"),
              _buildProfileTile(
                icon: Icons.add_home_outlined,
                title: "List your space",
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.addHouse);
                },
              ),
              _buildProfileTile(
                icon: Icons.home_work_outlined,
                title: "Manage your homes",
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.manageHouse);
                },
              ),

              const Divider(indent: 20, endIndent: 20, height: 40),

              _buildSectionTitle(context, "Support"),
              _buildProfileTile(
                icon: Icons.help_outline,
                title: "How it works",
                onTap: () {},
              ),
              _buildProfileTile(
                icon: Icons.headset_mic_outlined,
                title: "Get help",
                onTap: () {},
              ),

              const SizedBox(height: 20),
              
              // Logout Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: OutlinedButton(
                  onPressed: () => authRepo.signOut(),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                  ),
                  child: Text(l10n.logout),
                ),
              ),
              const SizedBox(height: 40),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
      ),
    );
  }

  Widget _buildProfileTile({
    required IconData icon,
    required String title,
    VoidCallback? onTap,
    Widget? trailing,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      leading: Icon(icon, color: Colors.black87),
      title: Text(title, style: const TextStyle(fontSize: 16)),
      trailing: trailing ?? const Icon(Icons.arrow_forward_ios, size: 14),
      onTap: onTap,
    );
  }
}

class LanguageDropdown extends StatelessWidget {
  const LanguageDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Consumer<LocaleProvider>(
      builder: (context, provider, child) {
        return DropdownButton<Locale>(
          value: provider.locale,
          underline: const SizedBox(),
          onChanged: (Locale? locale) {
            if (locale != null) provider.setLocale(locale);
          },
          items: [
            DropdownMenuItem(value: const Locale('en'), child: Text(l10n.english)),
            DropdownMenuItem(value: const Locale('am'), child: Text(l10n.amharic)),
          ],
        );
      },
    );
  }
}
