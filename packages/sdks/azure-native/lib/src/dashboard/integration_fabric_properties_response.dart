// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IntegrationFabricPropertiesResponse({
  /// The resource Id of the Azure resource which is used to configure Grafana data source. E.g., an Azure Monitor Workspace, an Azure Data Explorer cluster, etc.
  final pulumi.Input<String?>? dataSourceResourceId,

  /// Provisioning state of the resource.
  required final pulumi.Input<String> provisioningState,

  /// A list of integration scenarios covered by this integration fabric
  final pulumi.Input<List<String>?>? scenarios,

  /// The resource Id of the Azure resource being integrated with Azure Managed Grafana. E.g., an Azure Kubernetes Service cluster.
  final pulumi.Input<String?>? targetResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSourceResourceId': ?dataSourceResourceId,
      'provisioningState': provisioningState,
      'scenarios': ?scenarios,
      'targetResourceId': ?targetResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSourceResourceId: pulumi.decodeOptionalInput(
        map['dataSourceResourceId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scenarios: pulumi.decodeOptionalInput(
        map['scenarios'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetResourceId: pulumi.decodeOptionalInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
