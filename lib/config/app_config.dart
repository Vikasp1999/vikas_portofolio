import 'dart:convert';

class AppConfig {
  final String projectName;
  final ThemeConfig theme;
  final ResponsiveDesign responsiveDesign;
  final NavigationConfig navigation;
  final PagesConfig pages;

  AppConfig({
    required this.projectName,
    required this.theme,
    required this.responsiveDesign,
    required this.navigation,
    required this.pages,
  });

  factory AppConfig.fromJson(Map<String, dynamic> json) {
    return AppConfig(
      projectName: json['project_name'] as String,
      theme: ThemeConfig.fromJson(json['theme'] as Map<String, dynamic>),
      responsiveDesign: ResponsiveDesign.fromJson(
          json['responsive_design'] as Map<String, dynamic>),
      navigation: NavigationConfig.fromJson(
          json['navigation'] as Map<String, dynamic>),
      pages: PagesConfig.fromJson(json['pages'] as Map<String, dynamic>),
    );
  }

  static AppConfig get defaultConfig {
    const jsonString = '''
{
  "project_name": "VikasPortfolioApp",
  "theme": {
    "primary_color": "#4AB3F4",
    "secondary_color": "#FFFFFF",
    "background_color": "#F7FBFF",
    "text_color": "#0A1A2F",
    "font_family": "Poppins",
    "style": "modern",
    "glassmorphism": true,
    "animations": true,
    "smooth_transitions": true
  },
  "responsive_design": {
    "enabled": true,
    "breakpoints": {
      "mobile": 0,
      "tablet": 600,
      "large_tablet": 900,
      "desktop": 1200,
      "ultra_wide": 1600
    },
    "layout_rules": {
      "mobile": "single_column",
      "tablet": "dual_column",
      "desktop": "two_or_three_column",
      "ultra_wide": "four_column"
    }
  },
  "navigation": {
    "type": "responsive",
    "mobile_nav": "bottom_nav",
    "tablet_nav": "side_nav_collapsed",
    "desktop_nav": "side_nav_expanded"
  },
  "pages": {
    "home": {
      "title": "Home",
      "hero_section": {
        "name": "Vikas P",
        "title": "Flutter Developer",
        "tagline": "Building high-quality cross-platform apps using Flutter, Dart, Firebase & modern architectures.",
        "profile_image": "assets/profile.png",
        "buttons": [
          { "text": "View Projects", "action": "go_to_projects" },
          { "text": "Download Resume", "action": "download_resume" }
        ],
        "animation": "fade_in_up",
        "layout": {
          "mobile": "stacked",
          "desktop": "side_by_side"
        }
      },
      "about_preview": {
        "text": "Flutter Developer with 3+ years of experience building scalable apps in E-commerce, Travel, AI Chat, and Networking domains with strong expertise in Flutter, Dart, and Firebase.",
        "button": { "text": "Read More", "action": "go_to_about" },
        "animation": "slide_from_left"
      },
      "skills_preview": {
        "animation": "scale_in",
        "items": [
          "Dart", "Flutter", "Firebase", "REST API",
          "Provider", "GetX", "BLoC", "Clean Architecture"
        ],
        "layout": {
          "mobile": "chip_scroll",
          "desktop": "grid_3"
        },
        "button": { "text": "View All Skills", "action": "go_to_about" }
      },
      "featured_projects": {
        "title": "Featured Projects",
        "animation": "fade_in",
        "layout": {
          "mobile": "vertical_list",
          "desktop": "grid_3"
        },
        "projects": [
          {
            "name": "QuickBizz",
            "category": "E-Commerce",
            "image": "assets/projects/placeholder1.png",
            "description": "A B2B wholesale marketplace."
          },
          {
            "name": "Meal Mate",
            "category": "Food Delivery",
            "image": "assets/projects/placeholder2.png",
            "description": "Cross-platform food ordering app."
          },
          {
            "name": "Sponz",
            "category": "Networking",
            "image": "assets/projects/placeholder3.png",
            "description": "Mentorship and expert discovery app."
          }
        ],
        "button": { "text": "See All Projects", "action": "go_to_projects" }
      },
      "contact_preview": {
        "email": "vikas.workjs@gmail.com",
        "phone": "+91 7401540004",
        "button": { "text": "Contact Me", "action": "go_to_contact" }
      }
    },
    "about": {
      "title": "About Me",
      "animation": "fade_in_up",
      "profile": {
        "name": "Vikas P",
        "role": "Flutter Developer",
        "location": "Chennai, Tamil Nadu",
        "description": "Flutter Developer with 3+ years building visually appealing, high-performance applications using Flutter, Dart, MVVM, Provider, Firebase, REST APIs, and Clean Architecture."
      },
      "skills": {
        "categories": {
          "Programming Languages": ["Dart", "Java"],
          "Frameworks & Libraries": ["Flutter", "Firebase SDK", "Dio", "HTTP"],
          "State Management": ["Provider", "GetX", "BLoC", "setState"],
          "Architectures": ["MVVM", "Clean Architecture"],
          "Databases": ["SQLite", "SharedPreferences", "Cloud Firestore"],
          "Tools": ["Android Studio", "VS Code", "Cursor", "Windsurf", "Postman"],
          "APIs & Services": ["REST API", "Google Sign-In", "Push Notifications", "Google Places API"]
        },
        "layout": {
          "mobile": "vertical_list",
          "desktop": "grid_3"
        }
      },
      "education": {
        "items": [
          {
            "degree": "M.Sc. Information Technology",
            "institution": "University of Madras",
            "year": "2022–2024"
          },
          {
            "degree": "B.Sc. Computer Science",
            "institution": "Thiruthangal Nadar College",
            "year": "2018–2021"
          }
        ],
        "layout": {
          "mobile": "vertical_list",
          "desktop": "timeline_horizontal"
        }
      }
    },
    "projects": {
      "title": "Projects",
      "animation": "fade_in",
      "layout": {
        "mobile": "vertical_cards",
        "tablet": "grid_2",
        "desktop": "grid_3",
        "ultra_wide": "grid_4"
      },
      "hover_effect": "scale_shadow",
      "items": [
        {
          "name": "QuickBizz",
          "category": "E-Commerce",
          "image": "assets/projects/placeholder1.png",
          "description": "B2B wholesale marketplace connecting retailers and wholesalers.",
          "responsibilities": [
            "Built modules for ordering, payments, and stock visibility",
            "Integrated APIs and Firebase",
            "Optimized performance"
          ],
          "technologies": ["Flutter", "Provider", "REST API", "Firebase"]
        },
        {
          "name": "Meal Mate",
          "category": "Food Delivery",
          "image": "assets/projects/placeholder2.png",
          "description": "Cross-platform food delivery platform.",
          "responsibilities": [
            "Developed full UI",
            "Integrated payment gateway",
            "Improved performance & retained users"
          ],
          "technologies": ["Flutter", "GetX", "Firebase", "Payment Gateway"]
        },
        {
          "name": "Sponz",
          "category": "Networking & Mentorship",
          "image": "assets/projects/placeholder3.png",
          "description": "Professional mentorship & expert discovery app.",
          "responsibilities": [
            "Implemented recommendation system",
            "Developed chat & video calling features",
            "Integrated Google Places & Firebase messaging"
          ],
          "technologies": ["Flutter", "Provider", "Firebase", "Google Places"]
        },
        {
          "name": "Boxicons",
          "category": "AI Chat",
          "image": "assets/projects/placeholder4.png",
          "description": "AI-powered chat platform with historical characters.",
          "responsibilities": [
            "Created category-based character system",
            "Integrated in-app purchases",
            "Built real-time chat with AI"
          ],
          "technologies": ["Flutter", "REST API", "AI Integration"]
        },
        {
          "name": "Uncar",
          "category": "Travel",
          "image": "assets/projects/placeholder5.png",
          "description": "Cloud-based fleet management mobile app.",
          "responsibilities": [
            "Real-time tracking implementation",
            "Fleet onboarding system",
            "OTA integrations"
          ],
          "technologies": ["Flutter", "MVVM", "REST API"]
        },
        {
          "name": "HireMeCar",
          "category": "Travel",
          "image": "assets/projects/placeholder6.png",
          "description": "Taxi rental app serving 100+ cities.",
          "responsibilities": [
            "Booking modules",
            "Real-time tracking",
            "Payment integration"
          ],
          "technologies": ["Flutter", "REST API", "Google Maps"]
        }
      ]
    },
    "experience": {
      "title": "Experience",
      "layout": {
        "mobile": "vertical_list",
        "desktop": "timeline_vertical"
      },
      "jobs": [
        {
          "role": "Flutter Developer",
          "company": "Gnxtace Technologies Pvt. Ltd.",
          "period": "July 2024 – Present",
          "work": [
            "Developed e-commerce and networking apps",
            "Integrated Firebase & real-time APIs",
            "Improved UI/UX & performance"
          ]
        },
        {
          "role": "Flutter Developer",
          "company": "Aurven Technologies",
          "period": "Oct 2023 – Oct 2024",
          "work": [
            "Built travel and fleet apps",
            "Integrated OTA APIs",
            "Improved booking experience"
          ]
        }
      ]
    },
    "contact": {
      "title": "Contact Me",
      "animation": "scale_in",
      "fields": ["name", "email", "message"],
      "method": "mailto",
      "email_to": "vikas.workjs@gmail.com",
      "submit_action": "mailto:vikas.workjs@gmail.com?subject=Portfolio Contact&body={{message}}",
      "success_message": "Your message has been created in your email app!"
    },
    "resume": {
      "title": "Resume",
      "file_path": "assets/VikasCV.pdf",
      "button_text": "Download Resume"
    }
  }
}
''';
    return AppConfig.fromJson(jsonDecode(jsonString));
  }
}

class ThemeConfig {
  final String primaryColor;
  final String secondaryColor;
  final String backgroundColor;
  final String textColor;
  final String fontFamily;
  final String style;
  final bool glassmorphism;
  final bool animations;
  final bool smoothTransitions;

  ThemeConfig({
    required this.primaryColor,
    required this.secondaryColor,
    required this.backgroundColor,
    required this.textColor,
    required this.fontFamily,
    required this.style,
    required this.glassmorphism,
    required this.animations,
    required this.smoothTransitions,
  });

  factory ThemeConfig.fromJson(Map<String, dynamic> json) {
    return ThemeConfig(
      primaryColor: json['primary_color'] as String,
      secondaryColor: json['secondary_color'] as String,
      backgroundColor: json['background_color'] as String,
      textColor: json['text_color'] as String,
      fontFamily: json['font_family'] as String,
      style: json['style'] as String,
      glassmorphism: json['glassmorphism'] as bool,
      animations: json['animations'] as bool,
      smoothTransitions: json['smooth_transitions'] as bool,
    );
  }
}

class ResponsiveDesign {
  final bool enabled;
  final Breakpoints breakpoints;
  final LayoutRules layoutRules;

  ResponsiveDesign({
    required this.enabled,
    required this.breakpoints,
    required this.layoutRules,
  });

  factory ResponsiveDesign.fromJson(Map<String, dynamic> json) {
    return ResponsiveDesign(
      enabled: json['enabled'] as bool,
      breakpoints: Breakpoints.fromJson(json['breakpoints'] as Map<String, dynamic>),
      layoutRules: LayoutRules.fromJson(json['layout_rules'] as Map<String, dynamic>),
    );
  }
}

class Breakpoints {
  final int mobile;
  final int tablet;
  final int largeTablet;
  final int desktop;
  final int ultraWide;

  Breakpoints({
    required this.mobile,
    required this.tablet,
    required this.largeTablet,
    required this.desktop,
    required this.ultraWide,
  });

  factory Breakpoints.fromJson(Map<String, dynamic> json) {
    return Breakpoints(
      mobile: json['mobile'] as int,
      tablet: json['tablet'] as int,
      largeTablet: json['large_tablet'] as int,
      desktop: json['desktop'] as int,
      ultraWide: json['ultra_wide'] as int,
    );
  }
}

class LayoutRules {
  final String mobile;
  final String tablet;
  final String desktop;
  final String ultraWide;

  LayoutRules({
    required this.mobile,
    required this.tablet,
    required this.desktop,
    required this.ultraWide,
  });

  factory LayoutRules.fromJson(Map<String, dynamic> json) {
    return LayoutRules(
      mobile: json['mobile'] as String,
      tablet: json['tablet'] as String,
      desktop: json['desktop'] as String,
      ultraWide: json['ultra_wide'] as String,
    );
  }
}

class NavigationConfig {
  final String type;
  final String mobileNav;
  final String tabletNav;
  final String desktopNav;

  NavigationConfig({
    required this.type,
    required this.mobileNav,
    required this.tabletNav,
    required this.desktopNav,
  });

  factory NavigationConfig.fromJson(Map<String, dynamic> json) {
    return NavigationConfig(
      type: json['type'] as String,
      mobileNav: json['mobile_nav'] as String,
      tabletNav: json['tablet_nav'] as String,
      desktopNav: json['desktop_nav'] as String,
    );
  }
}

class PagesConfig {
  final HomePageConfig home;
  final AboutPageConfig about;
  final ProjectsPageConfig projects;
  final ExperiencePageConfig experience;
  final ContactPageConfig contact;
  final ResumePageConfig resume;

  PagesConfig({
    required this.home,
    required this.about,
    required this.projects,
    required this.experience,
    required this.contact,
    required this.resume,
  });

  factory PagesConfig.fromJson(Map<String, dynamic> json) {
    return PagesConfig(
      home: HomePageConfig.fromJson(json['home'] as Map<String, dynamic>),
      about: AboutPageConfig.fromJson(json['about'] as Map<String, dynamic>),
      projects: ProjectsPageConfig.fromJson(json['projects'] as Map<String, dynamic>),
      experience: ExperiencePageConfig.fromJson(json['experience'] as Map<String, dynamic>),
      contact: ContactPageConfig.fromJson(json['contact'] as Map<String, dynamic>),
      resume: ResumePageConfig.fromJson(json['resume'] as Map<String, dynamic>),
    );
  }
}

class HomePageConfig {
  final String title;
  final HeroSectionConfig heroSection;
  final AboutPreviewConfig aboutPreview;
  final SkillsPreviewConfig skillsPreview;
  final FeaturedProjectsConfig featuredProjects;
  final ContactPreviewConfig contactPreview;

  HomePageConfig({
    required this.title,
    required this.heroSection,
    required this.aboutPreview,
    required this.skillsPreview,
    required this.featuredProjects,
    required this.contactPreview,
  });

  factory HomePageConfig.fromJson(Map<String, dynamic> json) {
    return HomePageConfig(
      title: json['title'] as String,
      heroSection: HeroSectionConfig.fromJson(json['hero_section'] as Map<String, dynamic>),
      aboutPreview: AboutPreviewConfig.fromJson(json['about_preview'] as Map<String, dynamic>),
      skillsPreview: SkillsPreviewConfig.fromJson(json['skills_preview'] as Map<String, dynamic>),
      featuredProjects: FeaturedProjectsConfig.fromJson(json['featured_projects'] as Map<String, dynamic>),
      contactPreview: ContactPreviewConfig.fromJson(json['contact_preview'] as Map<String, dynamic>),
    );
  }
}

class HeroSectionConfig {
  final String name;
  final String title;
  final String tagline;
  final String profileImage;
  final List<ButtonConfig> buttons;
  final String animation;
  final LayoutConfig layout;

  HeroSectionConfig({
    required this.name,
    required this.title,
    required this.tagline,
    required this.profileImage,
    required this.buttons,
    required this.animation,
    required this.layout,
  });

  factory HeroSectionConfig.fromJson(Map<String, dynamic> json) {
    return HeroSectionConfig(
      name: json['name'] as String,
      title: json['title'] as String,
      tagline: json['tagline'] as String,
      profileImage: json['profile_image'] as String,
      buttons: (json['buttons'] as List)
          .map((e) => ButtonConfig.fromJson(e as Map<String, dynamic>))
          .toList(),
      animation: json['animation'] as String,
      layout: LayoutConfig.fromJson(json['layout'] as Map<String, dynamic>),
    );
  }
}

class ButtonConfig {
  final String text;
  final String action;

  ButtonConfig({required this.text, required this.action});

  factory ButtonConfig.fromJson(Map<String, dynamic> json) {
    return ButtonConfig(
      text: json['text'] as String,
      action: json['action'] as String,
    );
  }
}

class LayoutConfig {
  final String mobile;
  final String desktop;

  LayoutConfig({required this.mobile, required this.desktop});

  factory LayoutConfig.fromJson(Map<String, dynamic> json) {
    return LayoutConfig(
      mobile: json['mobile'] as String,
      desktop: json['desktop'] as String,
    );
  }
}

class AboutPreviewConfig {
  final String text;
  final ButtonConfig button;
  final String animation;

  AboutPreviewConfig({
    required this.text,
    required this.button,
    required this.animation,
  });

  factory AboutPreviewConfig.fromJson(Map<String, dynamic> json) {
    return AboutPreviewConfig(
      text: json['text'] as String,
      button: ButtonConfig.fromJson(json['button'] as Map<String, dynamic>),
      animation: json['animation'] as String,
    );
  }
}

class SkillsPreviewConfig {
  final String animation;
  final List<String> items;
  final LayoutConfig layout;
  final ButtonConfig button;

  SkillsPreviewConfig({
    required this.animation,
    required this.items,
    required this.layout,
    required this.button,
  });

  factory SkillsPreviewConfig.fromJson(Map<String, dynamic> json) {
    return SkillsPreviewConfig(
      animation: json['animation'] as String,
      items: (json['items'] as List).map((e) => e as String).toList(),
      layout: LayoutConfig.fromJson(json['layout'] as Map<String, dynamic>),
      button: ButtonConfig.fromJson(json['button'] as Map<String, dynamic>),
    );
  }
}

class FeaturedProjectsConfig {
  final String title;
  final String animation;
  final LayoutConfig layout;
  final List<ProjectItemConfig> projects;
  final ButtonConfig button;

  FeaturedProjectsConfig({
    required this.title,
    required this.animation,
    required this.layout,
    required this.projects,
    required this.button,
  });

  factory FeaturedProjectsConfig.fromJson(Map<String, dynamic> json) {
    return FeaturedProjectsConfig(
      title: json['title'] as String,
      animation: json['animation'] as String,
      layout: LayoutConfig.fromJson(json['layout'] as Map<String, dynamic>),
      projects: (json['projects'] as List)
          .map((e) => ProjectItemConfig.fromJson(e as Map<String, dynamic>))
          .toList(),
      button: ButtonConfig.fromJson(json['button'] as Map<String, dynamic>),
    );
  }
}

class ProjectItemConfig {
  final String name;
  final String category;
  final String image;
  final String description;
  final List<String>? responsibilities;
  final List<String>? technologies;

  ProjectItemConfig({
    required this.name,
    required this.category,
    required this.image,
    required this.description,
    this.responsibilities,
    this.technologies,
  });

  factory ProjectItemConfig.fromJson(Map<String, dynamic> json) {
    return ProjectItemConfig(
      name: json['name'] as String,
      category: json['category'] as String,
      image: json['image'] as String,
      description: json['description'] as String,
      responsibilities: json['responsibilities'] != null
          ? (json['responsibilities'] as List).map((e) => e as String).toList()
          : null,
      technologies: json['technologies'] != null
          ? (json['technologies'] as List).map((e) => e as String).toList()
          : null,
    );
  }
}

class ContactPreviewConfig {
  final String email;
  final String phone;
  final ButtonConfig button;

  ContactPreviewConfig({
    required this.email,
    required this.phone,
    required this.button,
  });

  factory ContactPreviewConfig.fromJson(Map<String, dynamic> json) {
    return ContactPreviewConfig(
      email: json['email'] as String,
      phone: json['phone'] as String,
      button: ButtonConfig.fromJson(json['button'] as Map<String, dynamic>),
    );
  }
}

class AboutPageConfig {
  final String title;
  final String animation;
  final ProfileConfig profile;
  final SkillsConfig skills;
  final EducationConfig education;

  AboutPageConfig({
    required this.title,
    required this.animation,
    required this.profile,
    required this.skills,
    required this.education,
  });

  factory AboutPageConfig.fromJson(Map<String, dynamic> json) {
    return AboutPageConfig(
      title: json['title'] as String,
      animation: json['animation'] as String,
      profile: ProfileConfig.fromJson(json['profile'] as Map<String, dynamic>),
      skills: SkillsConfig.fromJson(json['skills'] as Map<String, dynamic>),
      education: EducationConfig.fromJson(json['education'] as Map<String, dynamic>),
    );
  }
}

class ProfileConfig {
  final String name;
  final String role;
  final String location;
  final String description;

  ProfileConfig({
    required this.name,
    required this.role,
    required this.location,
    required this.description,
  });

  factory ProfileConfig.fromJson(Map<String, dynamic> json) {
    return ProfileConfig(
      name: json['name'] as String,
      role: json['role'] as String,
      location: json['location'] as String,
      description: json['description'] as String,
    );
  }
}

class SkillsConfig {
  final Map<String, List<String>> categories;
  final LayoutConfig layout;

  SkillsConfig({required this.categories, required this.layout});

  factory SkillsConfig.fromJson(Map<String, dynamic> json) {
    return SkillsConfig(
      categories: Map<String, List<String>>.from(
        (json['categories'] as Map).map(
          (key, value) => MapEntry(
            key as String,
            (value as List).map((e) => e as String).toList(),
          ),
        ),
      ),
      layout: LayoutConfig.fromJson(json['layout'] as Map<String, dynamic>),
    );
  }
}

class EducationConfig {
  final List<EducationItemConfig> items;
  final LayoutConfig layout;

  EducationConfig({required this.items, required this.layout});

  factory EducationConfig.fromJson(Map<String, dynamic> json) {
    return EducationConfig(
      items: (json['items'] as List)
          .map((e) => EducationItemConfig.fromJson(e as Map<String, dynamic>))
          .toList(),
      layout: LayoutConfig.fromJson(json['layout'] as Map<String, dynamic>),
    );
  }
}

class EducationItemConfig {
  final String degree;
  final String institution;
  final String year;

  EducationItemConfig({
    required this.degree,
    required this.institution,
    required this.year,
  });

  factory EducationItemConfig.fromJson(Map<String, dynamic> json) {
    return EducationItemConfig(
      degree: json['degree'] as String,
      institution: json['institution'] as String,
      year: json['year'] as String,
    );
  }
}

class ProjectsPageConfig {
  final String title;
  final String animation;
  final ProjectsLayoutConfig layout;
  final String hoverEffect;
  final List<ProjectItemConfig> items;

  ProjectsPageConfig({
    required this.title,
    required this.animation,
    required this.layout,
    required this.hoverEffect,
    required this.items,
  });

  factory ProjectsPageConfig.fromJson(Map<String, dynamic> json) {
    return ProjectsPageConfig(
      title: json['title'] as String,
      animation: json['animation'] as String,
      layout: ProjectsLayoutConfig.fromJson(json['layout'] as Map<String, dynamic>),
      hoverEffect: json['hover_effect'] as String,
      items: (json['items'] as List)
          .map((e) => ProjectItemConfig.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class ProjectsLayoutConfig {
  final String mobile;
  final String tablet;
  final String desktop;
  final String ultraWide;

  ProjectsLayoutConfig({
    required this.mobile,
    required this.tablet,
    required this.desktop,
    required this.ultraWide,
  });

  factory ProjectsLayoutConfig.fromJson(Map<String, dynamic> json) {
    return ProjectsLayoutConfig(
      mobile: json['mobile'] as String,
      tablet: json['tablet'] as String,
      desktop: json['desktop'] as String,
      ultraWide: json['ultra_wide'] as String,
    );
  }
}

class ExperiencePageConfig {
  final String title;
  final LayoutConfig layout;
  final List<JobConfig> jobs;

  ExperiencePageConfig({
    required this.title,
    required this.layout,
    required this.jobs,
  });

  factory ExperiencePageConfig.fromJson(Map<String, dynamic> json) {
    return ExperiencePageConfig(
      title: json['title'] as String,
      layout: LayoutConfig.fromJson(json['layout'] as Map<String, dynamic>),
      jobs: (json['jobs'] as List)
          .map((e) => JobConfig.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class JobConfig {
  final String role;
  final String company;
  final String period;
  final List<String> work;

  JobConfig({
    required this.role,
    required this.company,
    required this.period,
    required this.work,
  });

  factory JobConfig.fromJson(Map<String, dynamic> json) {
    return JobConfig(
      role: json['role'] as String,
      company: json['company'] as String,
      period: json['period'] as String,
      work: (json['work'] as List).map((e) => e as String).toList(),
    );
  }
}

class ContactPageConfig {
  final String title;
  final String animation;
  final List<String> fields;
  final String method;
  final String emailTo;
  final String submitAction;
  final String successMessage;

  ContactPageConfig({
    required this.title,
    required this.animation,
    required this.fields,
    required this.method,
    required this.emailTo,
    required this.submitAction,
    required this.successMessage,
  });

  factory ContactPageConfig.fromJson(Map<String, dynamic> json) {
    return ContactPageConfig(
      title: json['title'] as String,
      animation: json['animation'] as String,
      fields: (json['fields'] as List).map((e) => e as String).toList(),
      method: json['method'] as String,
      emailTo: json['email_to'] as String,
      submitAction: json['submit_action'] as String,
      successMessage: json['success_message'] as String,
    );
  }
}

class ResumePageConfig {
  final String title;
  final String filePath;
  final String buttonText;

  ResumePageConfig({
    required this.title,
    required this.filePath,
    required this.buttonText,
  });

  factory ResumePageConfig.fromJson(Map<String, dynamic> json) {
    return ResumePageConfig(
      title: json['title'] as String,
      filePath: json['file_path'] as String,
      buttonText: json['button_text'] as String,
    );
  }
}

