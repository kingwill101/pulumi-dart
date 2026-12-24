import 'package:pulumi/pulumi.dart' as pulumi;

/// The HTTP method to use.
enum HTTPConfigurationMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGet("Get"),
  valuePost("Post");

  static HTTPConfigurationMethod fromValue(String value) => switch (value) {
    "Get" => .valueGet,
    "Post" => .valuePost,
    _ => throw ArgumentError('Unknown HTTPConfigurationMethod value: $value'),
  };
}
