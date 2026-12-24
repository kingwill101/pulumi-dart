import 'package:pulumi/pulumi.dart' as pulumi;

/// The endpoint type.
enum EndpointType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureVM("AzureVM"),
  valueAzureVNet("AzureVNet"),
  valueAzureSubnet("AzureSubnet"),
  valueExternalAddress("ExternalAddress"),
  valueMMAWorkspaceMachine("MMAWorkspaceMachine"),
  valueMMAWorkspaceNetwork("MMAWorkspaceNetwork"),
  valueAzureArcVM("AzureArcVM"),
  valueAzureVMSS("AzureVMSS"),
  valueAzureArcNetwork("AzureArcNetwork");

  static EndpointType fromValue(String value) => switch (value) {
    "AzureVM" => .valueAzureVM,
    "AzureVNet" => .valueAzureVNet,
    "AzureSubnet" => .valueAzureSubnet,
    "ExternalAddress" => .valueExternalAddress,
    "MMAWorkspaceMachine" => .valueMMAWorkspaceMachine,
    "MMAWorkspaceNetwork" => .valueMMAWorkspaceNetwork,
    "AzureArcVM" => .valueAzureArcVM,
    "AzureVMSS" => .valueAzureVMSS,
    "AzureArcNetwork" => .valueAzureArcNetwork,
    _ => throw ArgumentError('Unknown EndpointType value: $value'),
  };
}
