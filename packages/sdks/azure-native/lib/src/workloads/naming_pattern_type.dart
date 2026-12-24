import 'package:pulumi/pulumi.dart' as pulumi;

/// The pattern type to be used for resource naming.
enum NamingPatternType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fullResourceName("FullResourceName");

  static NamingPatternType fromValue(String value) => switch (value) {
    "FullResourceName" => .fullResourceName,
    _ => throw ArgumentError('Unknown NamingPatternType value: $value'),
  };
}
