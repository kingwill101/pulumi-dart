import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] The compute type of the endpoint.
enum EndpointComputeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  managed("Managed"),
  kubernetes("Kubernetes"),
  azureMLCompute("AzureMLCompute");

  static EndpointComputeType fromValue(String value) => switch (value) {
    "Managed" => .managed,
    "Kubernetes" => .kubernetes,
    "AzureMLCompute" => .azureMLCompute,
    _ => throw ArgumentError('Unknown EndpointComputeType value: $value'),
  };
}
