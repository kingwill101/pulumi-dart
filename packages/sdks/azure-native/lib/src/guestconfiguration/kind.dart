import 'package:pulumi/pulumi.dart' as pulumi;

/// Kind of the guest configuration. For example:DSC
enum Kind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dSC("DSC");

  static Kind fromValue(String value) => switch (value) {
    "DSC" => .dSC,
    _ => throw ArgumentError('Unknown Kind value: $value'),
  };
}
