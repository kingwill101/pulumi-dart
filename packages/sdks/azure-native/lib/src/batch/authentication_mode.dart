import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication mode for the Batch account.
enum AuthenticationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sharedKey("SharedKey"),
  aAD("AAD"),
  taskAuthenticationToken("TaskAuthenticationToken");

  static AuthenticationMode fromValue(String value) => switch (value) {
    "SharedKey" => .sharedKey,
    "AAD" => .aAD,
    "TaskAuthenticationToken" => .taskAuthenticationToken,
    _ => throw ArgumentError('Unknown AuthenticationMode value: $value'),
  };
}
