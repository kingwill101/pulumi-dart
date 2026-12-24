import 'package:pulumi/pulumi.dart' as pulumi;

/// Link type.
enum LinkTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUpdateAlways("UpdateAlways"),
  valueCopyIfNull("CopyIfNull");

  static LinkTypes fromValue(String value) => switch (value) {
    "UpdateAlways" => .valueUpdateAlways,
    "CopyIfNull" => .valueCopyIfNull,
    _ => throw ArgumentError('Unknown LinkTypes value: $value'),
  };
}
