import 'package:pulumi/pulumi.dart' as pulumi;

/// Volume can be expanded or not
enum VolumeExpansion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allow("Allow"),
  disallow("Disallow");

  static VolumeExpansion fromValue(String value) => switch (value) {
    "Allow" => .allow,
    "Disallow" => .disallow,
    _ => throw ArgumentError('Unknown VolumeExpansion value: $value'),
  };
}
