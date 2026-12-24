import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the server that represents the environment.
enum EnvironmentServerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureAPIManagement("Azure API Management"),
  azureComputeService("Azure compute service"),
  apigeeAPIManagement("Apigee API Management"),
  aWSAPIGateway("AWS API Gateway"),
  kongAPIGateway("Kong API Gateway"),
  kubernetes("Kubernetes"),
  muleSoftAPIManagement("MuleSoft API Management");

  static EnvironmentServerType fromValue(String value) => switch (value) {
    "Azure API Management" => .azureAPIManagement,
    "Azure compute service" => .azureComputeService,
    "Apigee API Management" => .apigeeAPIManagement,
    "AWS API Gateway" => .aWSAPIGateway,
    "Kong API Gateway" => .kongAPIGateway,
    "Kubernetes" => .kubernetes,
    "MuleSoft API Management" => .muleSoftAPIManagement,
    _ => throw ArgumentError('Unknown EnvironmentServerType value: $value'),
  };
}
