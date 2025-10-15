enum AuthStatus {
  unauthenticated,
  authenticated,
  guest,
}

enum GiveawayType {
  basic('Basic Draw'),
  advanced('Advanced Draw'),
  unknown('Unknown');

  final String toName;
  const GiveawayType(this.toName);

  factory GiveawayType.fromString(String value) {
    return GiveawayType.values.singleWhere(
      (element) => element.toName == value,
      orElse: () => GiveawayType.unknown,
    );
  }
}

enum HomeDataStatus { initial, loading, success, error }

enum OrderCount { initial, loading, success, error }

enum AcceptOrder { initial, loading, success, error }

enum VendorMyOrdersStatus { initial, loading, success, error }

enum DeliveryPartnerStatus { initial, loading, success, error }

enum FinishOrderStatus { initial, loading, success, error }

enum CategoryStatus { initial, loading, success, error }
enum CategoryStatusInner { initial, loading, success, error }
enum IsMarkingOutOfStock { initial, loading, success, error }
enum IsProductDetailStatus { initial, loading, success, error }
enum IsChangeStatusProduct { initial, loading, success, error }
enum UserType {
  guestUser,
  guestInfluencer,
  user,
  influencer,
}

enum CampaignPreview {
  drafts,
  onGoing,
  completed,
}

enum LoginType {
  standard,
  social,
}

enum BubbleRtlAlignment {
  left,
  right,
}

enum TypingIndicatorMode {
  /// Show avatars of typing users.
  avatar,

  /// Show both avatars and names for typing users.
  both,

  /// Show names of typing users.
  name,
}

enum PostLinkType {
  instagram('Instagram', 1),
  facebook('Facebook', 2),
  youtube('Youtube', 0),
  tiktok('Tiktok', 3),
  unknown('Unknown', 4);

  final String toName;
  final int id;
  const PostLinkType(this.toName, this.id);

  factory PostLinkType.fromString(String value) {
    return PostLinkType.values.singleWhere(
      (element) => element.toName.toLowerCase() == value.toLowerCase(),
      orElse: () => PostLinkType.unknown,
    );
  }
}

enum Preferences {
  none,
  winner,
  giveaway,
  rule,
  profile,
  basic,
}

enum UserRole {
  user,
  influencer,
}

enum GiveawayDateFilter {
  today,
  thisweek,
  thisMonth,
  sixMonth,
}

enum EventStatus {
  draft(0),
  ongoing(1),
  processing(2),
  delayed(3),
  completed(4),
  joined(6),
  archive(5);

  final int id;
  const EventStatus(this.id);

  static EventStatus? status(int id) {
    final value = EventStatus.values.where(
      (value) => value.id == id,
    );

    return value.isEmpty ? null : value.first;
  }
}

enum ApprovelStatus {
  pending,
  approved,
  rejected,
}

enum SocialSigninMethod {
  google,
  apple,
  instagram,
}

enum GiveawayFormat {
  giveaway,
  campaign;
}

enum TicketStatus {
  pending,
  rejected,
  solved,
}

enum CampainViewState {
  idle,
  search,
  filter,
}

enum SelectionType {
  giveaway('giveaway'),
  campaign('campaign '),
  previusGiveaway('previous_giveaway');

  final String name;
  const SelectionType(this.name);
}

enum CoinUpdateType {
  giveaway('giveaway'),
  campaign('campaign'),
  historyUnlock('unlock_history'),
  couponApply('coupon_applied'),
  purchase('coin_purchase');

  final String name;
  const CoinUpdateType(this.name);
}
