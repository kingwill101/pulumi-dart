// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of a migrate project.
class const MigrateProjectProperties({
  /// Provisioning state of the migrate project.
  final pulumi.Input<dynamic>? provisioningState,

  /// Gets or sets the state of public network access.
  final pulumi.Input<String?>? publicNetworkAccess,

  /// Gets or sets the list of tools registered with the migrate project.
  final pulumi.Input<List<String>?>? registeredTools,

  /// Service endpoint.
  final pulumi.Input<String?>? serviceEndpoint,

  /// Utility storage account id.
  final pulumi.Input<String?>? utilityStorageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'registeredTools': ?registeredTools,
      'serviceEndpoint': ?serviceEndpoint,
      'utilityStorageAccountId': ?utilityStorageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      registeredTools: pulumi.decodeOptionalInput(
        map['registeredTools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceEndpoint: pulumi.decodeOptionalInput(
        map['serviceEndpoint'],
        pulumi.decodeString,
      ),
      utilityStorageAccountId: pulumi.decodeOptionalInput(
        map['utilityStorageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
