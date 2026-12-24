import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether the filter is an allow list or deny list. For more detail, please refer to the FilterType model.
enum FilterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allow("Allow"),
  deny("Deny");

  static FilterType fromValue(String value) => switch (value) {
    "Allow" => .allow,
    "Deny" => .deny,
    _ => throw ArgumentError('Unknown FilterType value: $value'),
  };
}
