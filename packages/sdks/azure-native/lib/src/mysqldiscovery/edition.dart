import 'package:pulumi/pulumi.dart' as pulumi;

/// mysql server edition.
enum Edition(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCommunity("Community"),
  valueEnterprise("Enterprise");

  static Edition fromValue(String value) => switch (value) {
    "Community" => .valueCommunity,
    "Enterprise" => .valueEnterprise,
    _ => throw ArgumentError('Unknown Edition value: $value'),
  };
}
