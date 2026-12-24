// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Enable protection input properties.
class const EnableProtectionInputProperties({
  /// The Policy Id.
  final pulumi.Input<String?>? policyId,

  /// The protectable item Id.
  final pulumi.Input<String?>? protectableItemId,

  /// The ReplicationProviderInput. For HyperVReplicaAzure provider, it will be AzureEnableProtectionInput object. For San provider, it will be SanEnableProtectionInput object. For HyperVReplicaAzure provider, it can be null.
  final pulumi.Input<dynamic>? providerSpecificDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyId': ?policyId,
      'protectableItemId': ?protectableItemId,
      'providerSpecificDetails': ?providerSpecificDetails,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
      protectableItemId: pulumi.decodeOptionalInput(
        map['protectableItemId'],
        pulumi.decodeString,
      ),
      providerSpecificDetails: pulumi.decodeOptionalInput(
        map['providerSpecificDetails'],
        (value) => value,
      ),
    );
  }
}
