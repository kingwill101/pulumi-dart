// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'az_stack_hcicluster_properties.dart';

/// AzStackHCI fabric model custom properties.
class const AzStackHCIFabricModelCustomProperties({
  /// Gets or sets the ARM Id of the AzStackHCI site.
  required final pulumi.Input<String> azStackHciSiteId,

  /// AzStackHCI cluster properties.
  required final pulumi.Input<AzStackHCIClusterProperties> cluster,

  /// Gets or sets the instance type.
  /// Expected value is 'AzStackHCI'.
  required final pulumi.Input<String> instanceType,

  /// Gets or sets the Migration solution ARM Id.
  required final pulumi.Input<String> migrationSolutionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azStackHciSiteId': azStackHciSiteId,
      'cluster':
          pulumi.Input.mapInputValue<
            AzStackHCIClusterProperties,
            Map<String, dynamic>
          >(cluster, (value) => value.toMap()),
      'instanceType': instanceType,
      'migrationSolutionId': migrationSolutionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azStackHciSiteId: pulumi.decodeInput(
        map['azStackHciSiteId'],
        pulumi.decodeString,
      ),
      cluster: pulumi.decodeObjectInput(
        map['cluster'],
        AzStackHCIClusterProperties.fromMap,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      migrationSolutionId: pulumi.decodeInput(
        map['migrationSolutionId'],
        pulumi.decodeString,
      ),
    );
  }
}
