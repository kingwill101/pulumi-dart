import 'package:pulumi/pulumi.dart' as pulumi;

/// Action to be taken when the operation fails for a object.
enum OnFailure(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  break_("break");

  static OnFailure fromValue(String value) => switch (value) {
    "break" => .break_,
    _ => throw ArgumentError('Unknown OnFailure value: $value'),
  };
}
