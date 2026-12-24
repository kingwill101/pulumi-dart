// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_agent_user_assigned_identity_response.dart';

/// Azure Active Directory identity configuration for a resource.
class const JobAgentIdentityResponse({
  /// The job agent identity tenant id
  final pulumi.Input<String?>? tenantId,

  /// The job agent identity type
  required final pulumi.Input<String> type,

  /// The resource ids of the user assigned identities to use
  final pulumi.Input<Map<String, JobAgentUserAssignedIdentityResponse>?>?
  userAssignedIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tenantId': ?tenantId,
      'type': type,
      'userAssignedIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, JobAgentUserAssignedIdentityResponse>,
            Map<String, Map<String, dynamic>>
          >(
            userAssignedIdentities,
            (value) =>
                pulumi.Input.encodeMapValues<
                  JobAgentUserAssignedIdentityResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userAssignedIdentities: pulumi.decodeOptionalInput(
        map['userAssignedIdentities'],
        (value) => pulumi.decodeObjectMap(
          value,
          JobAgentUserAssignedIdentityResponse.fromMap,
        ),
      ),
    );
  }
}
