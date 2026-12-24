import 'package:pulumi/pulumi.dart' as pulumi;

/// Action to be taken when the operation is successful for a object.
enum OnSuccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  continue_("continue");

  static OnSuccess fromValue(String value) => switch (value) {
    "continue" => .continue_,
    _ => throw ArgumentError('Unknown OnSuccess value: $value'),
  };
}
