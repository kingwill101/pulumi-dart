import 'package:pulumi/pulumi.dart' as pulumi;

/// Share kind.
enum ShareKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCopyBased("CopyBased"),
  valueInPlace("InPlace");

  static ShareKind fromValue(String value) => switch (value) {
    "CopyBased" => .valueCopyBased,
    "InPlace" => .valueInPlace,
    _ => throw ArgumentError('Unknown ShareKind value: $value'),
  };
}
