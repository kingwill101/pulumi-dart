// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_policy_assignment_identity.dart';
import 'get_policy_assignment_non_compliance_message.dart';

/// Result data returned by getPolicyAssignment.
class const GetPolicyAssignmentResult({
  /// The description of this Policy Assignment.
  final String? description,

  /// The display name of this Policy Assignment.
  final String? displayName,

  /// Whether this Policy is enforced or not?
  final bool? enforce,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `identity` block as defined below.
  final List<GetPolicyAssignmentIdentity>? identities,

  /// The Azure Region where the Policy Assignment exists.
  final String? location,

  /// A JSON mapping of any Metadata for this Policy.
  final String? metadata,
  final String? name,

  /// A `nonComplianceMessage` block as defined below.
  final List<GetPolicyAssignmentNonComplianceMessage>? nonComplianceMessages,

  /// A `notScopes` block as defined below.
  final List<String>? notScopes,

  /// A JSON mapping of any Parameters for this Policy.
  final String? parameters,

  /// The ID of the assigned Policy Definition.
  final String? policyDefinitionId,
  final String? scopeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'enforce': ?enforce,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPolicyAssignmentIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'metadata': ?metadata,
      'name': ?name,
      'nonComplianceMessages': ?switch (nonComplianceMessages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPolicyAssignmentNonComplianceMessage,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'notScopes': ?notScopes,
      'parameters': ?parameters,
      'policyDefinitionId': ?policyDefinitionId,
      'scopeId': ?scopeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      enforce: pulumi.decodeOptional(map['enforce'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) =>
            pulumi.decodeObjectList(value, GetPolicyAssignmentIdentity.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(map['metadata'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nonComplianceMessages: pulumi.decodeOptional(
        map['nonComplianceMessages'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPolicyAssignmentNonComplianceMessage.fromMap,
        ),
      ),
      notScopes: pulumi.decodeOptional(
        map['notScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeOptional(map['parameters'], pulumi.decodeString),
      policyDefinitionId: pulumi.decodeOptional(
        map['policyDefinitionId'],
        pulumi.decodeString,
      ),
      scopeId: pulumi.decodeOptional(map['scopeId'], pulumi.decodeString),
    );
  }
}
