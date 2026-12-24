// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VMware migrate fabric model custom properties.
class const VMwareMigrateFabricModelCustomPropertiesResponse({
  /// Gets or sets the instance type.
  /// Expected value is 'VMwareMigrate'.
  required final pulumi.Input<String> instanceType,

  /// Gets or sets the ARM Id of the migration solution.
  required final pulumi.Input<String> migrationSolutionId,

  /// Gets or sets the ARM Id of the VMware site.
  required final pulumi.Input<String> vmwareSiteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceType': instanceType,
      'migrationSolutionId': migrationSolutionId,
      'vmwareSiteId': vmwareSiteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      migrationSolutionId: pulumi.decodeInput(
        map['migrationSolutionId'],
        pulumi.decodeString,
      ),
      vmwareSiteId: pulumi.decodeInput(
        map['vmwareSiteId'],
        pulumi.decodeString,
      ),
    );
  }
}
