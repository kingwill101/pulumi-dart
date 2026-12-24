import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the nic allocation method.
enum IPAddressAllocationMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnset("unset"),
  valueDynamic("dynamic"),
  valueStatic("static"),
  valueLinklayer("linklayer"),
  valueRandom("random"),
  valueOther("other");

  static IPAddressAllocationMethod fromValue(String value) => switch (value) {
    "unset" => .valueUnset,
    "dynamic" => .valueDynamic,
    "static" => .valueStatic,
    "linklayer" => .valueLinklayer,
    "random" => .valueRandom,
    "other" => .valueOther,
    _ => throw ArgumentError('Unknown IPAddressAllocationMethod value: $value'),
  };
}
