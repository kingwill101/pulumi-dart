// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a Server Migration Specific properties base model.
class const ServerMigrationSpecificPropertiesResponse({
  /// A type definition that refers the id to an Azure Resource Manager resource.
  final pulumi.Input<String?>? currentJobId,

  /// A type definition that refers the id to an Azure Resource Manager resource.
  final pulumi.Input<String?>? drApplianceInventoryId,

  /// Migration Specific Properties Instance Types.
  /// Expected value is 'ServerMigration'.
  required final pulumi.Input<String> instanceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentJobId': ?currentJobId,
      'drApplianceInventoryId': ?drApplianceInventoryId,
      'instanceType': instanceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentJobId: pulumi.decodeOptionalInput(
        map['currentJobId'],
        pulumi.decodeString,
      ),
      drApplianceInventoryId: pulumi.decodeOptionalInput(
        map['drApplianceInventoryId'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
    );
  }
}
