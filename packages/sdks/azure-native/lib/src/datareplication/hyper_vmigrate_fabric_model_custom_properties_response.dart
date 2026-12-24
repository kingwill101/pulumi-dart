// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// HyperV migrate fabric model custom properties.
class const HyperVMigrateFabricModelCustomPropertiesResponse({
  /// Gets or sets the fabric container Id.
  required final pulumi.Input<String> fabricContainerId,

  /// Gets or sets the fabric resource Id.
  required final pulumi.Input<String> fabricResourceId,

  /// Gets or sets the ARM Id of the HyperV site.
  required final pulumi.Input<String> hyperVSiteId,

  /// Gets or sets the instance type.
  /// Expected value is 'HyperVMigrate'.
  required final pulumi.Input<String> instanceType,

  /// Gets or sets the migration hub Uri.
  required final pulumi.Input<String> migrationHubUri,

  /// Gets or sets the migration solution ARM Id.
  required final pulumi.Input<String> migrationSolutionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricContainerId': fabricContainerId,
      'fabricResourceId': fabricResourceId,
      'hyperVSiteId': hyperVSiteId,
      'instanceType': instanceType,
      'migrationHubUri': migrationHubUri,
      'migrationSolutionId': migrationSolutionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricContainerId: pulumi.decodeInput(
        map['fabricContainerId'],
        pulumi.decodeString,
      ),
      fabricResourceId: pulumi.decodeInput(
        map['fabricResourceId'],
        pulumi.decodeString,
      ),
      hyperVSiteId: pulumi.decodeInput(
        map['hyperVSiteId'],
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
