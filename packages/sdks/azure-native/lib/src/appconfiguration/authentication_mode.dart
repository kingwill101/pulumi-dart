import 'package:pulumi/pulumi.dart' as pulumi;

/// The data plane proxy authentication mode. This property manages the authentication mode of request to the data plane resources.
enum AuthenticationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLocal("Local"),
  valuePassThrough("Pass-through");

  static AuthenticationMode fromValue(String value) => switch (value) {
    "Local" => .valueLocal,
    "Pass-through" => .valuePassThrough,
    _ => throw ArgumentError('Unknown AuthenticationMode value: $value'),
  };
}
