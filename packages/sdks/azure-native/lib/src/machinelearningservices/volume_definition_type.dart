import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of Volume Definition. Possible Values: bind,volume,tmpfs,npipe
enum VolumeDefinitionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bind("bind"),
  volume("volume"),
  tmpfs("tmpfs"),
  npipe("npipe");

  static VolumeDefinitionType fromValue(String value) => switch (value) {
    "bind" => .bind,
    "volume" => .volume,
    "tmpfs" => .tmpfs,
    "npipe" => .npipe,
    _ => throw ArgumentError('Unknown VolumeDefinitionType value: $value'),
  };
}
