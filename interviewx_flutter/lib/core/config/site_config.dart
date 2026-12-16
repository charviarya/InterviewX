/// Public contact details. Nothing is hard-coded: set them when building, e.g.
/// `flutter build web --dart-define=CONTACT_EMAIL=hello@example.com
///   --dart-define=GITHUB_URL=https://github.com/your-org`.
/// Links that are not configured are simply not shown.
class SiteConfig {
  static const contactEmail = String.fromEnvironment('CONTACT_EMAIL');
  static const githubUrl = String.fromEnvironment('GITHUB_URL');
  static const linkedinUrl = String.fromEnvironment('LINKEDIN_URL');
  static const xUrl = String.fromEnvironment('X_URL');

  static bool get hasContactEmail => contactEmail.isNotEmpty;
  static bool get hasSocialLinks =>
      githubUrl.isNotEmpty || linkedinUrl.isNotEmpty || xUrl.isNotEmpty;
}
