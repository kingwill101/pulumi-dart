import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates how to authorize and/or authenticate devices to access the gateway.
enum GatewayConfigGatewayAuthMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gatewayAuthMethodUnspecified("GATEWAY_AUTH_METHOD_UNSPECIFIED"),
  associationOnly("ASSOCIATION_ONLY"),
  deviceAuthTokenOnly("DEVICE_AUTH_TOKEN_ONLY"),
  associationAndDeviceAuthToken("ASSOCIATION_AND_DEVICE_AUTH_TOKEN");

  static GatewayConfigGatewayAuthMethod fromValue(String value) =>
      switch (value) {
        "GATEWAY_AUTH_METHOD_UNSPECIFIED" => .gatewayAuthMethodUnspecified,
        "ASSOCIATION_ONLY" => .associationOnly,
        "DEVICE_AUTH_TOKEN_ONLY" => .deviceAuthTokenOnly,
        "ASSOCIATION_AND_DEVICE_AUTH_TOKEN" => .associationAndDeviceAuthToken,
        _ => throw ArgumentError(
          'Unknown GatewayConfigGatewayAuthMethod value: $value',
        ),
      };
}
