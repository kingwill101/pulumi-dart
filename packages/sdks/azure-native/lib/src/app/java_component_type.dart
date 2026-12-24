import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the Java Component.
enum JavaComponentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSpringBootAdmin("SpringBootAdmin"),
  valueSpringCloudEureka("SpringCloudEureka"),
  valueSpringCloudConfig("SpringCloudConfig"),
  valueSpringCloudGateway("SpringCloudGateway"),
  valueNacos("Nacos");

  static JavaComponentType fromValue(String value) => switch (value) {
    "SpringBootAdmin" => .valueSpringBootAdmin,
    "SpringCloudEureka" => .valueSpringCloudEureka,
    "SpringCloudConfig" => .valueSpringCloudConfig,
    "SpringCloudGateway" => .valueSpringCloudGateway,
    "Nacos" => .valueNacos,
    _ => throw ArgumentError('Unknown JavaComponentType value: $value'),
  };
}
