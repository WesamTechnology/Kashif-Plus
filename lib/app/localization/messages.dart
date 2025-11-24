import 'package:get/get.dart';

class Messages extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'ar': {
          "app_title": "كاشف الأرقام",
          "start": "ابدأ",
          "next": "التالي",
          "allow": "السماح",
          "deny": "رفض",
          "search": "بحث",
          "no_results": "لا توجد نتائج",
          "settings": "الإعدادات",
          "language": "اللغة",
          "theme": "المظهر",
          "dark_mode": "الوضع الليلي",
          "privacy_policy": "سياسة الخصوصية",
          "about_us": "من نحن",
          "upload_contacts": "رفع جهات الاتصال",
          "uploading": "جاري الرفع...",
          "upload_success": "تم الرفع بنجاح",
          "upload_error": "حدث خطأ أثناء الرفع",
          "permission_title": "إذن الوصول لجهات الاتصال",
          "permission_desc":
              "نحتاج للوصول لجهات الاتصال لبناء قاعدة البيانات المشفرة. لن يتم مشاركة الأرقام الحقيقية أبداً.",
          "onboarding_1_title": "مرحباً بك",
          "onboarding_1_desc":
              "تطبيق كاشف الأرقام يساعدك في معرفة هوية المتصل.",
          "onboarding_2_title": "الخصوصية أولاً",
          "onboarding_2_desc": "بياناتك مشفرة بالكامل باستخدام SHA-256.",
          "onboarding_3_title": "شارك معنا",
          "onboarding_3_desc": "ساهم في بناء أكبر دليل أرقام آمن.",
          "search_hint": "أدخل الرقم أو الاسم...",
          "search_by_name": "بحث بالاسم",
          "search_by_number": "بحث بالرقم",
          "sources": "عدد المصادر",
          "name": "الاسم",
          "delete_data": "حذف بياناتي",
          "delete_confirm": "هل أنت متأكد من حذف بياناتك؟",
          "cancel": "إلغاء",
          "confirm": "تأكيد",
          "monitor_number": "مراقبة رقمي",
          "monitor_title": "احصل على تنبيهات",
          "monitor_desc":
              "سنقوم بتنبيهك إذا ظهر رقمك في قاعدة البيانات الخاصة بنا.",
          "currently_monitoring": "تتم مراقبة الرقم:",
          "check_now": "افحص الآن",
          "stop": "إيقاف",
          "enter_phone": "أدخل رقم الهاتف",
          "start_monitoring": "بدء المراقبة",
          "monitor_alert_title": "تنبيه!",
          "monitor_alert_msg":
              "تم العثور على رقمك ({phone}) في قاعدة البيانات!\n\nالاسم المسجل: {name}\nعدد المصادر: {sources}",
          "monitor_safe_title": "آمن",
          "monitor_safe_msg": "رقمك ({phone}) غير موجود حالياً في قاعدة البيانات.",
          "monitor_stopped_title": "تم الإيقاف",
          "monitor_stopped_msg": "لم تعد تراقب أي رقم.",
          "privacy_protection_title": "حماية البيانات",
          "privacy_protection_content":
              "نحن نأخذ خصوصيتك على محمل الجد. يتم تشفير جميع أرقام الهواتف باستخدام SHA-256 قبل تخزينها. هذا يعني أننا لا نقوم بتخزين الأرقام الحقيقية بتنسيق قابل للقراءة أبداً.",
          "privacy_usage_title": "كيف نستخدم البيانات",
          "privacy_usage_content":
              "تستخدم البيانات فقط لغرض التعرف على المتصلين المجهولين. نحن لا نبيع بياناتك لأطراف ثالثة ولا نستخدمها لأغراض تسويقية.",
          "privacy_rights_title": "حقوقك",
          "privacy_rights_content":
              "لديك الحق في طلب حذف بياناتك في أي وقت باستخدام خيار 'حذف بياناتي' في الإعدادات.",
          "privacy_contact_title": "الوصول لجهات الاتصال",
          "privacy_contact_content":
              "نحن نصل إلى جهات اتصالك فقط لبناء قاعدة بيانات المجتمع. نحن لا نرسل رسائل لجهات اتصالك ولا نرسل لهم بريداً عشوائياً.",
          "about_desc":
              "كاشف الأرقام هو تطبيق مجتمعي مصمم لمساعدتك في التعرف على المتصلين المجهولين وحماية نفسك من المكالمات المزعجة.",
          "about_mission_title": "مهمتنا",
          "about_mission_content":
              "إنشاء أكبر دليل هواتف آمن وموجه نحو الخصوصية في العالم. نحن نؤمن بالشفافية والأمان قبل كل شيء.",
          "about_choose_title": "لماذا تختارنا؟",
          "about_choose_content":
              "• تشفير متقدم SHA-256\n• تعرف فوري على المتصل\n• قاعدة بيانات مدعومة من المجتمع\n• مجاني 100%",
          "about_version_title": "الإصدار",
          "error_empty_phone": "يرجى إدخال رقم هاتف صحيح",
          "error_generic": "حدث خطأ: {error}",
          // Legacy keys
          "enter_phone_or_name": "أدخل الاسم أو الرقم",
          "start_searching": "ابدأ البحث الآن",
          "unknown": "غير معروف",
        },
        'en': {
          "app_title": "Number Identifier",
          "start": "Start",
          "next": "Next",
          "allow": "Allow",
          "deny": "Deny",
          "search": "Search",
          "no_results": "No results",
          "settings": "Settings",
          "language": "Language",
          "theme": "Theme",
          "dark_mode": "Dark Mode",
          "privacy_policy": "Privacy Policy",
          "about_us": "About Us",
          "upload_contacts": "Upload Contacts",
          "uploading": "Uploading...",
          "upload_success": "Upload Successful",
          "upload_error": "Error Uploading",
          "permission_title": "Contacts Permission",
          "permission_desc":
              "We need access to contacts to build the encrypted database. Real numbers are never shared.",
          "onboarding_1_title": "Welcome",
          "onboarding_1_desc": "Number Identifier helps you identify callers.",
          "onboarding_2_title": "Privacy First",
          "onboarding_2_desc": "Your data is fully encrypted using SHA-256.",
          "onboarding_3_title": "Join Us",
          "onboarding_3_desc":
              "Contribute to building the largest secure number directory.",
          "search_hint": "Enter number or name...",
          "search_by_name": "Search by Name",
          "search_by_number": "Search by Number",
          "sources": "Sources",
          "name": "Name",
          "delete_data": "Delete My Data",
          "delete_confirm": "Are you sure you want to delete your data?",
          "cancel": "Cancel",
          "confirm": "Confirm",
          "monitor_number": "Monitor My Number",
          "monitor_title": "Get Notified",
          "monitor_desc":
              "We will alert you if your number appears in our database.",
          "currently_monitoring": "Currently Monitoring:",
          "check_now": "Check Now",
          "stop": "Stop",
          "enter_phone": "Enter Phone Number",
          "start_monitoring": "Start Monitoring",
          "monitor_alert_title": "Alert!",
          "monitor_alert_msg":
              "Your number ({phone}) was found in the database!\n\nRegistered Name: {name}\nSources: {sources}",
          "monitor_safe_title": "Safe",
          "monitor_safe_msg":
              "Your number ({phone}) is NOT currently in the database.",
          "monitor_stopped_title": "Stopped",
          "monitor_stopped_msg": "You are no longer monitoring any number.",
          "privacy_protection_title": "Data Protection",
          "privacy_protection_content":
              "We take your privacy seriously. All phone numbers are hashed using SHA-256 encryption before being stored. This means we never store the actual phone numbers in a readable format.",
          "privacy_usage_title": "How We Use Data",
          "privacy_usage_content":
              "The data is used solely for the purpose of identifying unknown callers. We do not sell your data to third parties or use it for marketing purposes.",
          "privacy_rights_title": "Your Rights",
          "privacy_rights_content":
              "You have the right to request the deletion of your data at any time using the 'Delete My Data' option in the settings.",
          "privacy_contact_title": "Contact Access",
          "privacy_contact_content":
              "We access your contacts only to build the community database. We do not message your contacts or spam them.",
          "about_desc":
              "Number Identifier is a community-driven application designed to help you identify unknown callers and protect yourself from spam.",
          "about_mission_title": "Our Mission",
          "about_mission_content":
              "To create the world's largest, most secure, and privacy-focused phone directory. We believe in transparency and security above all else.",
          "about_choose_title": "Why Choose Us?",
          "about_choose_content":
              "• Advanced SHA-256 Encryption\n• Real-time Caller Identification\n• Community Powered Database\n• 100% Free to Use",
          "about_version_title": "Version",
          "error_empty_phone": "Please enter a valid phone number",
          "error_generic": "An error occurred: {error}",
          // Legacy keys
          "enter_phone_or_name": "Enter name or number",
          "start_searching": "Start searching now",
          "unknown": "Unknown",
        },
      };
}
