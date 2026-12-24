// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'az_stack_hcicluster_properties_response.dart';

/// AzStackHCI fabric model custom properties.
class const AzStackHCIFabricModelCustomPropertiesResponse({
  /// Gets or sets the Appliance name.
  required final pulumi.Input<List<String>> applianceName,

  /// Gets or sets the ARM Id of the AzStackHCI site.
  required final pulumi.Input<String> azStackHciSiteId,

  /// AzStackHCI cluster properties.
  required final pulumi.Input<AzStackHCIClusterPropertiesResponse> cluster,

  /// Gets or sets the fabric container Id.
  required final pulumi.Input<String> fabricContainerId,

  /// Gets or sets the fabric resource Id.
  required final pulumi.Input<String> fabricResourceId,

  /// Gets or sets the instance type.
  /// Expected value is 'AzStackHCI'.
  required final pulumi.Input<String> instanceType,

  /// Gets or sets the migration hub Uri.
  required final pulumi.Input<String> migrationHubUri,

  /// Gets or sets the Migration solution ARM Id.
  required final pulumi.Input<String> migrationSolutionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applianceName': applianceName,
      'azStackHciSiteId': azStackHciSiteId,
      'cluster':
          pulumi.Input.mapInputValue<
            AzStackHCIClusterPropertiesResponse,
            Map<String, dynamic>
          >(cluster, (value) => value.toMap()),
      'fabricContainerId': fabricContainerId,
      'fabricResourceId': fabricResourceId,
      'instanceType': instanceType,
      'migrationHubUri': migrationHubUri,
      'migrationSolutionId': migrationSolutionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applianceName: pulumi.decodeInput(
        map['applianceName'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azStackHciSiteId: pulumi.decodeInput(
        map['azStackHciSiteId'],
        pulumi.decodeString,
      ),
      cluster: pulumi.decodeObjectInput(
        map['cluster'],
        AzStackHCIClusterPropertiesResponse.fromMap,
      ),
      fabricContainerId: pulumi.decodeInput(
        map['fabricContainerId'],
        pulumi.decodeString,
      ),
      fabricResourceId: pulumi.decodeInput(
        map['fabricResourceId'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      migrationHubUri: pulumi.decodeInput(
        map['migrationHubUri'],
        pulumi.decodeString,
      ),
      migrationSolutionId: pulumi.decodeInput(
        map['migrationSolutionId'],
        pulumi.decodeString,
      ),
    );
  }
}
