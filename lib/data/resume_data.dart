import 'package:material_ui/material_ui.dart';

enum LinkKind { playStore, appStore, github, linkedIn, email, phone }

enum ProjectCategory {
  all('All'),
  ecommerceFood('Food & E-Commerce'),
  realTimeMaps('Real-Time & Maps'),
  businessPortal('Business & Portal'),
  healthcareService('Healthcare & Service');

  const ProjectCategory(this.label);
  final String label;
}

class PortfolioLink {
  const PortfolioLink({
    required this.label,
    required this.url,
    required this.kind,
  });

  final String label;
  final String url;
  final LinkKind kind;
}

class MetricStat {
  const MetricStat({required this.value, required this.label});

  final String value;
  final String label;
}

class ExperienceItem {
  const ExperienceItem({
    required this.role,
    required this.company,
    required this.location,
    required this.period,
    required this.highlights,
    this.isCurrent = false,
  });

  final String role;
  final String company;
  final String location;
  final String period;
  final List<String> highlights;
  final bool isCurrent;
}

class ProjectItem {
  const ProjectItem({
    required this.name,
    required this.subtitle,
    required this.category,
    required this.techStack,
    required this.highlights,
    this.links = const [],
    this.icon = Icons.phone_android_rounded,
  });

  final String name;
  final String subtitle;
  final ProjectCategory category;
  final List<String> techStack;
  final List<String> highlights;
  final List<PortfolioLink> links;
  final IconData icon;
}

class SkillGroup {
  const SkillGroup({
    required this.title,
    required this.skills,
    required this.icon,
  });

  final String title;
  final List<String> skills;
  final IconData icon;
}

class EducationItem {
  const EducationItem({
    required this.degree,
    required this.institution,
    required this.period,
  });

  final String degree;
  final String institution;
  final String period;
}

abstract final class ResumeData {
  static const String name = 'Adarsh C';
  static const String role = 'Flutter Developer';
  static const String location = 'Koyilandy, Kozhikode, Kerala, India';
  static const String phone = '+91 9526619390';
  static const String rawPhone = '9526619390';
  static const String email = 'adarshcvj@gmail.com';
  static const String linkedInUrl = 'https://www.linkedin.com/in/adarshc08';
  static const String githubUrl = 'https://github.com/adarshct';
  static const String portfolioUrl = 'https://adarshct.github.io';

  static const String summary =
      'Flutter Developer with 2+ years of professional experience building and '
      'maintaining cross-platform mobile applications. Proficient in Flutter, '
      'Dart, REST API integration, Firebase, and state management with '
      'BLoC/Cubit and GetX. Experienced in Clean Architecture and MVC, '
      'responsive UI development, business logic implementation, payment '
      'gateway integration, real-time tracking, deep linking, QR scanning, '
      'and Bluetooth thermal printing. Uses AI-assisted development tools '
      'including Amazon Q and Antigravity IDE to support development workflows.';

  static const List<MetricStat> metrics = [
    MetricStat(value: '2+ Years', label: 'Flutter Experience'),
    MetricStat(value: '8+ Apps', label: 'Production Platforms'),
    MetricStat(value: 'Android & iOS', label: 'Store Deployments'),
    MetricStat(value: 'BLoC & GetX', label: 'Clean Architecture'),
  ];

  static const List<ExperienceItem> experiences = [
    ExperienceItem(
      role: 'Flutter Developer',
      company: 'Tequevia Technologies',
      location: 'Kozhikode',
      period: 'April 2024 – Present',
      isCurrent: true,
      highlights: [
        'Develop and maintain cross-platform (Android & iOS) mobile applications using Flutter and Dart for food delivery, e-commerce, logistics, healthcare, sports retail, and business management use cases.',
        'Build responsive user interfaces, implement application workflows and business logic, and integrate REST APIs and Firebase services.',
        'Implement state management using BLoC/Cubit and GetX, applying Clean Architecture and MVC patterns based on project requirements.',
        'Integrate third-party services and device capabilities, including Cashfree and Razorpay payments, Google Maps, WebSocket/MQTT, deep links, QR scanning, and Bluetooth thermal printing.',
        'Contribute across the development lifecycle, including feature development, debugging, testing, maintenance, and app deployment.',
      ],
    ),
    ExperienceItem(
      role: 'Flutter Intern',
      company: 'Harwex Technology',
      location: 'Kozhikode',
      period: 'November 2023 – April 2024',
      highlights: [
        'Gained practical experience in Flutter and Dart application development, including REST API consumption and data handling.',
        'Learned and applied GetX state management, MVC architecture, and Hive local storage in Flutter development tasks.',
        'Built foundational version-control skills using Git, GitHub, and Bitbucket as part of the development workflow.',
      ],
    ),
  ];

  static const List<ProjectItem> projects = [
    ProjectItem(
      name: 'HomiFresh',
      subtitle: 'Multi-App Food Delivery & E-commerce Platform',
      category: ProjectCategory.ecommerceFood,
      icon: Icons.shopping_bag_outlined,
      techStack: [
        'Flutter',
        'Cubit',
        'Clean Architecture',
        'Cashfree',
        'Deep Linking',
        'Bluetooth Thermal Printing',
      ],
      highlights: [
        'Independently developed a multi-app platform comprising Customer, Vendor, and Delivery Partner applications for fish, meat, groceries, and vegetables.',
        'Implemented product browsing, cart, checkout, order processing, vendor management, and delivery tracking workflows.',
        'Integrated Cashfree payments with URL-based payment flows, deep linking, Cubit state management, Clean Architecture, and Bluetooth thermal receipt printing.',
        'Handled end-to-end development activities, including UI, API integration, business logic, third-party integrations, testing, debugging, and deployment.',
      ],
      links: [
        PortfolioLink(
          label: 'Customer App',
          url:
              'https://play.google.com/store/apps/details?id=com.tequevia.homifresh_customer&pcampaignid=web_share',
          kind: LinkKind.playStore,
        ),
        PortfolioLink(
          label: 'Delivery Partner App',
          url:
              'https://play.google.com/store/apps/details?id=com.tequevia.homifresh_delivery_agent&pcampaignid=web_share',
          kind: LinkKind.playStore,
        ),
        PortfolioLink(
          label: 'App Store',
          url: 'https://apps.apple.com/in/app/homifresh/id6813362067',
          kind: LinkKind.appStore,
        ),
      ],
    ),
    ProjectItem(
      name: 'Dottimo',
      subtitle: 'Multi-App Food Delivery Platform',
      category: ProjectCategory.realTimeMaps,
      icon: Icons.delivery_dining_outlined,
      techStack: [
        'Flutter',
        'Cubit / BLoC',
        'WebSocket / MQTT',
        'Google Maps',
        'Cashfree',
        'QR Scanning',
      ],
      highlights: [
        'Developed and maintained a multi-app ecosystem comprising Customer, Vendor, DottiGo Delivery, Franchise, and Marketing applications.',
        'Implemented real-time delivery tracking using WebSocket/MQTT and Google Maps for driver locations, delivery status, and map-based order tracking.',
        'Integrated Cashfree payments, URL-based payment flows, deep linking, QR scanning, Bluetooth thermal printing, and franchise/zone management features.',
        'Collaborated in a two-member team across Flutter UI, Cubit/BLoC, REST API integration, third-party integrations, testing, debugging, and deployment.',
      ],
      links: [
        PortfolioLink(
          label: 'Customer App',
          url:
              'https://play.google.com/store/apps/details?id=com.tequevia.dottimo_user&pcampaignid=web_share',
          kind: LinkKind.playStore,
        ),
        PortfolioLink(
          label: 'Supplier App',
          url:
              'https://play.google.com/store/apps/details?id=com.tequevia.dottimo_supplier&pcampaignid=web_share',
          kind: LinkKind.playStore,
        ),
        PortfolioLink(
          label: 'Delivery Agent App',
          url:
              'https://play.google.com/store/apps/details?id=com.tequevia.dottimo_delivery_agent&pcampaignid=web_share',
          kind: LinkKind.playStore,
        ),
      ],
    ),
    ProjectItem(
      name: 'HostelHub',
      subtitle: 'Hostel Management Application',
      category: ProjectCategory.businessPortal,
      icon: Icons.apartment_outlined,
      techStack: ['Flutter', 'Cubit / BLoC', 'Clean Architecture', 'Firebase'],
      highlights: [
        'Developing a centralized hostel management application for proprietors to manage properties, rooms, beds, residents, fees, and bookings.',
        'Implemented guided property and room setup, including floors/blocks, room types, room allocation, and bed-capacity management.',
        'Using Flutter, Cubit/BLoC, Clean Architecture, and Firebase; collaborating in a two-member development team.',
      ],
    ),
    ProjectItem(
      name: 'Wixtree',
      subtitle: 'SIM Sales & Management Portal',
      category: ProjectCategory.businessPortal,
      icon: Icons.sim_card_outlined,
      techStack: [
        'Flutter',
        'Cubit / BLoC',
        'Clean Architecture',
        'Firestore',
        'Firebase Storage',
        'Barcode Scanning',
      ],
      highlights: [
        'Developed features for customer onboarding, SIM/ICCID management, KYC verification, recharge tracking, and transaction history.',
        'Implemented Clean Architecture and Cubit/BLoC for application state and business logic.',
        'Integrated Firebase Firestore and Firebase Storage for customer, SIM, recharge, and KYC document data; built barcode scanning, search/filtering, and status management.',
      ],
    ),
    ProjectItem(
      name: 'Sportsense',
      subtitle: 'Sports E-commerce Application',
      category: ProjectCategory.ecommerceFood,
      icon: Icons.sports_soccer_outlined,
      techStack: ['Flutter', 'Cubit', 'Clean Architecture', 'Razorpay'],
      highlights: [
        'Developed product browsing and purchasing features, including catalog, categories, product details, cart, checkout, and order management.',
        'Implemented Clean Architecture and Cubit state management; integrated Razorpay with payment success and failure handling.',
      ],
    ),
    ProjectItem(
      name: 'KeyBees',
      subtitle: 'Technician Service Application',
      category: ProjectCategory.healthcareService,
      icon: Icons.engineering_outlined,
      techStack: ['Flutter', 'GetX', 'Geolocation', 'Play Store'],
      highlights: [
        'Worked on the technician application for KeyBees Technology, including AC service details and attendance marking using current location and images.',
        'Implemented features using GetX state management and contributed to publishing the application on Google Play.',
      ],
      links: [
        PortfolioLink(
          label: 'Technician App',
          url:
              'https://play.google.com/store/apps/details?id=com.tequevia.keybees_technician_live&pcampaignid=web_share',
          kind: LinkKind.playStore,
        ),
      ],
    ),
    ProjectItem(
      name: 'MaCare',
      subtitle: 'Healthcare Applications (Manappuram Healthcare)',
      category: ProjectCategory.healthcareService,
      icon: Icons.local_hospital_outlined,
      techStack: ['Flutter', 'GetX', 'REST APIs', 'Play Store'],
      highlights: [
        'Worked on Patient and Agent applications for MaCare Polyclinic (Manappuram Healthcare).',
        'Patient app features include doctor appointment booking, medicine purchases, and diagnostic test scheduling; used GetX for state management.',
      ],
      links: [
        PortfolioLink(
          label: 'Patient App',
          url:
              'https://play.google.com/store/apps/details?id=com.tequevia.macare_customer&pcampaignid=web_share',
          kind: LinkKind.playStore,
        ),
        PortfolioLink(
          label: 'Agent App',
          url:
              'https://play.google.com/store/apps/details?id=com.tequevia.macare_agent&pcampaignid=web_share',
          kind: LinkKind.playStore,
        ),
      ],
    ),
    ProjectItem(
      name: 'Surya Rewarding Point',
      subtitle: 'Customer Rewards Application',
      category: ProjectCategory.ecommerceFood,
      icon: Icons.qr_code_scanner_rounded,
      techStack: ['Flutter', 'GetX', 'QR Scanning', 'Play Store'],
      highlights: [
        'Independently developed User and Admin modules for a hardware-store rewards application where customers earn points through QR code scanning.',
        'Implemented GetX state management and published the application on Google Play.',
      ],
      links: [
        PortfolioLink(
          label: 'Play Store',
          url:
              'https://play.google.com/store/apps/details?id=com.tequevia.surya_reward_app&pcampaignid=web_share',
          kind: LinkKind.playStore,
        ),
      ],
    ),
  ];

  static const List<SkillGroup> skillGroups = [
    SkillGroup(
      title: 'Languages & Frameworks',
      icon: Icons.code_rounded,
      skills: ['Dart', 'Flutter'],
    ),
    SkillGroup(
      title: 'State Management',
      icon: Icons.hub_outlined,
      skills: ['BLoC', 'Cubit', 'GetX'],
    ),
    SkillGroup(
      title: 'Architecture & Development',
      icon: Icons.layers_outlined,
      skills: [
        'Clean Architecture',
        'MVC',
        'Responsive UI',
        'Business Logic',
        'Cross-Platform App Development',
      ],
    ),
    SkillGroup(
      title: 'Backend & API',
      icon: Icons.cloud_queue_rounded,
      skills: [
        'REST APIs',
        'Firebase',
        'FCM',
        'Firestore',
        'Firebase Storage',
        'Hive',
      ],
    ),
    SkillGroup(
      title: 'Integrations',
      icon: Icons.extension_outlined,
      skills: [
        'Cashfree',
        'Razorpay',
        'Google Maps',
        'WebSocket',
        'MQTT',
        'Deep Linking',
        'QR Code Scanning',
        'Bluetooth Thermal Printing',
      ],
    ),
    SkillGroup(
      title: 'Tools & Version Control',
      icon: Icons.terminal_rounded,
      skills: [
        'Git',
        'GitHub',
        'GitLab',
        'Bitbucket',
        'Jira',
        'Android Studio',
        'VS Code',
        'Sentry',
        'Amazon Q',
        'Antigravity IDE',
        'Xcode',
      ],
    ),
  ];

  static const List<EducationItem> education = [
    EducationItem(
      degree: 'Bachelor of Commerce (B.Com)',
      institution: 'Calicut University',
      period: '2018 – 2021',
    ),
    EducationItem(
      degree: 'Diploma in Computer Engineering',
      institution: 'Kerala Government Polytechnic College, Kozhikode',
      period: '2015 – 2018',
    ),
  ];

  static const List<String> languages = ['Malayalam', 'English', 'Tamil'];
}
