import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the link target.
enum LinkedServiceLinkType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSynapse("Synapse");

  static LinkedServiceLinkType fromValue(String value) => switch (value) {
    "Synapse" => .valueSynapse,
    _ => throw ArgumentError('Unknown LinkedServiceLinkType value: $value'),
  };
}
