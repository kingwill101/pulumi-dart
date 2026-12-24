import 'package:pulumi/pulumi.dart' as pulumi;

/// The property is for NFS share only. The default is NoRootSquash.
enum RootSquashType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNoRootSquash("NoRootSquash"),
  valueRootSquash("RootSquash"),
  valueAllSquash("AllSquash");

  static RootSquashType fromValue(String value) => switch (value) {
    "NoRootSquash" => .valueNoRootSquash,
    "RootSquash" => .valueRootSquash,
    "AllSquash" => .valueAllSquash,
    _ => throw ArgumentError('Unknown RootSquashType value: $value'),
  };
}
