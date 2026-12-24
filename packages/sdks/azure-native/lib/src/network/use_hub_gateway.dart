import 'package:pulumi/pulumi.dart' as pulumi;

/// Flag if need to use hub gateway.
enum UseHubGateway(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFalse("False"),
  valueTrue("True");

  static UseHubGateway fromValue(String value) => switch (value) {
    "False" => .valueFalse,
    "True" => .valueTrue,
    _ => throw ArgumentError('Unknown UseHubGateway value: $value'),
  };
}
