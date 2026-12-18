/// Who is using the app. One login screen, role decides the screens:
/// owner/staff/admin sign in with email + password, customers use
/// phone + OTP and only ever see their own dues.
enum AppRole { owner, staff, admin, customer }

extension AppRoleLabel on AppRole {
  String get label => switch (this) {
        AppRole.owner => 'মালিক (Owner)',
        AppRole.staff => 'কর্মচারী (Staff)',
        AppRole.admin => 'প্ল্যাটফর্ম অ্যাডমিন',
        AppRole.customer => 'ক্রেতা',
      };

  String get personName => switch (this) {
        AppRole.owner => 'রহিম উদ্দিন',
        AppRole.staff => 'সাকিব হাসান',
        AppRole.admin => 'প্রণয় পাল',
        AppRole.customer => 'করিম মিয়া',
      };

  /// Staff can sell and collect dues but never sees owner panel,
  /// billing, reports delete actions or staff management.
  bool get isOwner => this == AppRole.owner;
  bool get isStaff => this == AppRole.staff;
  bool get isAdmin => this == AppRole.admin;
}
