import 'package:pulumi/pulumi.dart' as pulumi;

/// The message scope.
enum MessageScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  registeredSubscriptions("RegisteredSubscriptions");

  static MessageScope fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "RegisteredSubscriptions" => .registeredSubscriptions,
    _ => throw ArgumentError('Unknown MessageScope value: $value'),
  };
}
