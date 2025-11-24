import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/settings_controller.dart';
import 'info_viewer_screen.dart';

class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      body: CustomScrollView(
        slivers: [
          // 1. Sliver App Bar with Gradient
          SliverAppBar(
            expandedHeight: 120.0,
            floating: false,
            pinned: true,
            backgroundColor: Theme.of(context).primaryColor,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'settings'.tr,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Theme.of(context).primaryColor,
                      Theme.of(context).primaryColor.withOpacity(0.8),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // 2. Settings List
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildSectionHeader(context, "General"),
                _buildSettingsCard(
                  context,
                  children: [
                    _buildListTile(
                      context,
                      icon: Icons.language_rounded,
                      title: 'language'.tr,
                      trailing: DropdownButton<String>(
                        value: controller.currentLanguage.value,
                        underline: SizedBox(),
                        icon: Icon(Icons.arrow_drop_down_rounded),
                        items: [
                          DropdownMenuItem(
                            value: 'ar',
                            child: Text(
                              'العربية',
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                          DropdownMenuItem(
                            value: 'en',
                            child: Text(
                              'English',
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                        ],
                        onChanged: (val) {
                          if (val != null) controller.changeLanguage(val);
                        },
                      ),
                    ),
                    Divider(height: 1, indent: 60),
                    Obx(
                      () => _buildListTile(
                        context,
                        icon: Icons.dark_mode_rounded,
                        title: 'dark_mode'.tr,
                        trailing: Switch(
                          value: controller.isDarkMode.value,
                          onChanged: (val) => controller.toggleTheme(),
                          activeColor: Theme.of(context).primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 24),
                _buildSectionHeader(context, "Privacy & Info"),
                _buildSettingsCard(
                  context,
                  children: [
                    _buildListTile(
                      context,
                      icon: Icons.privacy_tip_rounded,
                      title: 'privacy_policy'.tr,
                      onTap: () {
                        Get.to(
                          () => InfoViewerScreen(
                            title: 'privacy_policy'.tr,
                            sections: [
                              InfoSection(
                                title: "privacy_protection_title".tr,
                                content: "privacy_protection_content".tr,
                              ),
                              InfoSection(
                                title: "privacy_usage_title".tr,
                                content: "privacy_usage_content".tr,
                              ),
                              InfoSection(
                                title: "privacy_rights_title".tr,
                                content: "privacy_rights_content".tr,
                              ),
                              InfoSection(
                                title: "privacy_contact_title".tr,
                                content: "privacy_contact_content".tr,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    Divider(height: 1, indent: 60),
                    _buildListTile(
                      context,
                      icon: Icons.info_rounded,
                      title: 'about_us'.tr,
                      onTap: () {
                        Get.to(
                          () => InfoViewerScreen(
                            title: 'about_us'.tr,
                            sections: [
                              InfoSection(content: "about_desc".tr),
                              InfoSection(
                                title: "about_mission_title".tr,
                                content: "about_mission_content".tr,
                              ),
                              InfoSection(
                                title: "about_choose_title".tr,
                                content: "about_choose_content".tr,
                              ),
                              InfoSection(
                                title: "about_version_title".tr,
                                content: "1.0.0 (Beta)",
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),

                SizedBox(height: 24),
                _buildSectionHeader(context, "Tools"),
                _buildSettingsCard(
                  context,
                  children: [
                    _buildListTile(
                      context,
                      icon: Icons.notifications_active_rounded,
                      title: "monitor_number".tr,
                      onTap: () => Get.toNamed('/monitor'),
                    ),
                  ],
                ),

                SizedBox(height: 40),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, bottom: 8),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: Colors.grey[600],
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSettingsCard(
    BuildContext context, {
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildListTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    Color? iconColor,
    Color? textColor,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: (iconColor ?? Theme.of(context).primaryColor).withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: iconColor ?? Theme.of(context).primaryColor,
          size: 22,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: textColor ?? Colors.black87,
        ),
      ),
      trailing:
          trailing ??
          (onTap != null
              ? Icon(Icons.chevron_right_rounded, color: Colors.grey)
              : null),
      onTap: onTap,
    );
  }
}
