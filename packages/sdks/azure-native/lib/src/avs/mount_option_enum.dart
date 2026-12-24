import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode that describes whether the LUN has to be mounted as a datastore or
/// attached as a LUN
enum MountOptionEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  mOUNT("MOUNT"),
  aTTACH("ATTACH");

  static MountOptionEnum fromValue(String value) => switch (value) {
    "MOUNT" => .mOUNT,
    "ATTACH" => .aTTACH,
    _ => throw ArgumentError('Unknown MountOptionEnum value: $value'),
  };
}
