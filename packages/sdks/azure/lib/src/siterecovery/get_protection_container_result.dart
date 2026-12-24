// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getProtectionContainer.
class const GetProtectionContainerResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? recoveryFabricName,
  final String? recoveryVaultName,
  final String? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'recoveryFabricName': ?recoveryFabricName,
      'recoveryVaultName': ?recoveryVaultName,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      recoveryFabricName: pulumi.decodeOptional(
        map['recoveryFabricName'],
        pulumi.decodeString,
      ),
      recoveryVaultName: pulumi.decodeOptional(
        map['recoveryVaultName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
