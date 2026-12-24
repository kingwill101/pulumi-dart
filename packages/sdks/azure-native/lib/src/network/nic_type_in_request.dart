import 'package:pulumi/pulumi.dart' as pulumi;

/// NIC type. This should be either PublicNic or PrivateNic.
enum NicTypeInRequest(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePublicNic("PublicNic"),
  valuePrivateNic("PrivateNic");

  static NicTypeInRequest fromValue(String value) => switch (value) {
    "PublicNic" => .valuePublicNic,
    "PrivateNic" => .valuePrivateNic,
    _ => throw ArgumentError('Unknown NicTypeInRequest value: $value'),
  };
}
