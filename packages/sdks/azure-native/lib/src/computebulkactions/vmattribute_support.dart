import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether the VMSize supporting RDMA (Remote Direct Memory Access) should be used to build launch instances or not.
enum VMAttributeSupport(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  excluded("Excluded"),
  included("Included"),
  required("Required");

  static VMAttributeSupport fromValue(String value) => switch (value) {
    "Excluded" => .excluded,
    "Included" => .included,
    "Required" => .required,
    _ => throw ArgumentError('Unknown VMAttributeSupport value: $value'),
  };
}
