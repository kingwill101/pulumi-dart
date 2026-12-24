import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum MitigationInEffectEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  no("no"),
  yes("yes");

  static MitigationInEffectEnum fromValue(String value) => switch (value) {
    "no" => .no,
    "yes" => .yes,
    _ => throw ArgumentError('Unknown MitigationInEffectEnum value: $value'),
  };
}
