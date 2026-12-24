import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Type of the custom connector.
enum CustomConnectorCustomConnectorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  customConnectorTypeUnspecified("CUSTOM_CONNECTOR_TYPE_UNSPECIFIED"),
  openApi("OPEN_API"),
  proto("PROTO");

  static CustomConnectorCustomConnectorType fromValue(String value) =>
      switch (value) {
        "CUSTOM_CONNECTOR_TYPE_UNSPECIFIED" => .customConnectorTypeUnspecified,
        "OPEN_API" => .openApi,
        "PROTO" => .proto,
        _ => throw ArgumentError(
          'Unknown CustomConnectorCustomConnectorType value: $value',
        ),
      };
}
