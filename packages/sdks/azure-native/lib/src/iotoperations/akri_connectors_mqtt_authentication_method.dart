import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication method for the MQTT connection.
enum AkriConnectorsMqttAuthenticationMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  serviceAccountToken("ServiceAccountToken");

  static AkriConnectorsMqttAuthenticationMethod fromValue(String value) =>
      switch (value) {
        "ServiceAccountToken" => .serviceAccountToken,
        _ => throw ArgumentError(
          'Unknown AkriConnectorsMqttAuthenticationMethod value: $value',
        ),
      };
}
