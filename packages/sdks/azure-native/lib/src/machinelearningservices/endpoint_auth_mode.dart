import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] The authentication method for invoking the endpoint (data plane operation). Use 'Key' for key-based authentication. Use 'AMLToken' for Azure Machine Learning token-based authentication. Use 'AADToken' for Microsoft Entra token-based authentication.
enum EndpointAuthMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aMLToken("AMLToken"),
  key("Key"),
  aADToken("AADToken");

  static EndpointAuthMode fromValue(String value) => switch (value) {
    "AMLToken" => .aMLToken,
    "Key" => .key,
    "AADToken" => .aADToken,
    _ => throw ArgumentError('Unknown EndpointAuthMode value: $value'),
  };
}
