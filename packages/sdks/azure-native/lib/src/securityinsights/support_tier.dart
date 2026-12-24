import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of support for content item
enum SupportTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMicrosoft("Microsoft"),
  valuePartner("Partner"),
  valueCommunity("Community");

  static SupportTier fromValue(String value) => switch (value) {
    "Microsoft" => .valueMicrosoft,
    "Partner" => .valuePartner,
    "Community" => .valueCommunity,
    _ => throw ArgumentError('Unknown SupportTier value: $value'),
  };
}
