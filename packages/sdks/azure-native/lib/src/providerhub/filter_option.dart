import 'package:pulumi/pulumi.dart' as pulumi;

/// Filter option.
enum FilterOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  enableSubscriptionFilterOnTenant("EnableSubscriptionFilterOnTenant");

  static FilterOption fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "EnableSubscriptionFilterOnTenant" => .enableSubscriptionFilterOnTenant,
    _ => throw ArgumentError('Unknown FilterOption value: $value'),
  };
}
