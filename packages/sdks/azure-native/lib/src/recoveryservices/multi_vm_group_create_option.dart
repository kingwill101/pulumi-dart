import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether Multi VM group is auto created or specified by user.
enum MultiVmGroupCreateOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAutoCreated("AutoCreated"),
  valueUserSpecified("UserSpecified");

  static MultiVmGroupCreateOption fromValue(String value) => switch (value) {
    "AutoCreated" => .valueAutoCreated,
    "UserSpecified" => .valueUserSpecified,
    _ => throw ArgumentError('Unknown MultiVmGroupCreateOption value: $value'),
  };
}
