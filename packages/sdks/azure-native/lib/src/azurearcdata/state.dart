import 'package:pulumi/pulumi.dart' as pulumi;

/// The activation state of the license.
enum State(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInactive("Inactive"),
  valueActive("Active"),
  valueTerminated("Terminated");

  static State fromValue(String value) => switch (value) {
    "Inactive" => .valueInactive,
    "Active" => .valueActive,
    "Terminated" => .valueTerminated,
    _ => throw ArgumentError('Unknown State value: $value'),
  };
}
