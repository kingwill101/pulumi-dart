import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Specifies the authentication mode for the Serverless endpoint.
enum ServerlessInferenceEndpointAuthMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  key("Key"),
  aAD("AAD"),
  keyAndAAD("KeyAndAAD");

  static ServerlessInferenceEndpointAuthMode fromValue(String value) =>
      switch (value) {
        "Key" => .key,
        "AAD" => .aAD,
        "KeyAndAAD" => .keyAndAAD,
        _ => throw ArgumentError(
          'Unknown ServerlessInferenceEndpointAuthMode value: $value',
        ),
      };
}
