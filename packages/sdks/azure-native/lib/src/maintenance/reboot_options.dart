import 'package:pulumi/pulumi.dart' as pulumi;

/// Possible reboot preference as defined by the user based on which it would be decided to reboot the machine or not after the patch operation is completed.
enum RebootOptions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ifRequired("IfRequired"),
  never_("Never"),
  always("Always");

  static RebootOptions fromValue(String value) => switch (value) {
    "IfRequired" => .ifRequired,
    "Never" => .never_,
    "Always" => .always,
    _ => throw ArgumentError('Unknown RebootOptions value: $value'),
  };
}
