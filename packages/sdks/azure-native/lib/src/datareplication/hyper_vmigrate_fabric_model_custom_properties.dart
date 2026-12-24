// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// HyperV migrate fabric model custom properties.
class const HyperVMigrateFabricModelCustomProperties({
  /// Gets or sets the ARM Id of the HyperV site.
  required final pulumi.Input<String> hyperVSiteId,

  /// Gets or sets the instance type.
  /// Expected value is 'HyperVMigrate'.
  required final pulumi.Input<String> instanceType,

  /// Gets or sets the migration solution ARM Id.
  required final pulumi.Input<String> migrationSolutionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hyperVSiteId': hyperVSiteId,
      'instanceType': instanceType,
      'migrationSolutionId': migrationSolutionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hyperVSiteId: pulumi.decodeInput(
        map['hyperVSiteId'],
        pulumi.decodeString,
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
