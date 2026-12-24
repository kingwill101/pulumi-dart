import 'package:pulumi/pulumi.dart' as pulumi;

/// The message filter type.
enum MessageFilterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueInclude("Include"),
  valueExclude("Exclude");

  static MessageFilterType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Include" => .valueInclude,
    "Exclude" => .valueExclude,
    _ => throw ArgumentError('Unknown MessageFilterType value: $value'),
  };
}
