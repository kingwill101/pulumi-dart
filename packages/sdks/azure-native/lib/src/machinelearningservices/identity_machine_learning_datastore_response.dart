// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_assigned_identity_machine_learning_datastore_response.dart';

/// Identity for the resource.
class const IdentityMachineLearningDatastoreResponse({
  /// The principal ID of resource identity.
  required final pulumi.Input<String> principalId,

  /// The tenant ID of resource.
  required final pulumi.Input<String> tenantId,

  /// The identity type.
  final pulumi.Input<String?>? type,

  /// The user assigned identities associated with the resource.
  final pulumi.Input<
    Map<String, UserAssignedIdentityMachineLearningDatastoreResponse>?
  >?
  userAssignedIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalId': principalId,
      'tenantId': tenantId,
      'type': ?type,
      'userAssignedIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, UserAssignedIdentityMachineLearningDatastoreResponse>,
            Map<String, Map<String, dynamic>>
          >(
            userAssignedIdentities,
            (value) =>
                pulumi.Input.encodeMapValues<
                  UserAssignedIdentityMachineLearningDatastoreResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      userAssignedIdentities: pulumi.decodeOptionalInput(
        map['userAssignedIdentities'],
        (value) => pulumi.decodeObjectMap(
          value,
          UserAssignedIdentityMachineLearningDatastoreResponse.fromMap,
        ),
      ),
    );
  }
}
