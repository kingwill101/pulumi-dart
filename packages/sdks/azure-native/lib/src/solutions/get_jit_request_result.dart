// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_client_details_response.dart';
import 'jit_authorization_policies_response.dart';
import 'jit_scheduling_policy_response.dart';
import 'system_data_response.dart';

/// Result data returned by getJitRequest.
class const GetJitRequestResult({
  /// The parent application id.
  final String? applicationResourceId,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The client entity that created the JIT request.
  final ApplicationClientDetailsResponse? createdBy,

  /// Resource ID
  final String? id,

  /// The JIT authorization policies.
  final List<JitAuthorizationPoliciesResponse>? jitAuthorizationPolicies,

  /// The JIT request state.
  final String? jitRequestState,

  /// The JIT request properties.
  final JitSchedulingPolicyResponse? jitSchedulingPolicy,

  /// Resource location
  final String? location,

  /// Resource name
  final String? name,

  /// The JIT request provisioning state.
  final String? provisioningState,

  /// The publisher tenant id.
  final String? publisherTenantId,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// Resource tags
  final Map<String, String>? tags,

  /// Resource type
  final String? type,

  /// The client entity that last updated the JIT request.
  final ApplicationClientDetailsResponse? updatedBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationResourceId': ?applicationResourceId,
      'azureApiVersion': ?azureApiVersion,
      'createdBy': ?createdBy?.toMap(),
      'id': ?id,
      'jitAuthorizationPolicies': ?switch (jitAuthorizationPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            JitAuthorizationPoliciesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'jitRequestState': ?jitRequestState,
      'jitSchedulingPolicy': ?jitSchedulingPolicy?.toMap(),
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'publisherTenantId': ?publisherTenantId,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'updatedBy': ?updatedBy?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationResourceId: pulumi.decodeOptional(
        map['applicationResourceId'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeNullableObject(
        map['createdBy'],
        ApplicationClientDetailsResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      jitAuthorizationPolicies: pulumi.decodeOptional(
        map['jitAuthorizationPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          JitAuthorizationPoliciesResponse.fromMap,
        ),
      ),
      jitRequestState: pulumi.decodeOptional(
        map['jitRequestState'],
        pulumi.decodeString,
      ),
      jitSchedulingPolicy: pulumi.decodeNullableObject(
        map['jitSchedulingPolicy'],
        JitSchedulingPolicyResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publisherTenantId: pulumi.decodeOptional(
        map['publisherTenantId'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedBy: pulumi.decodeNullableObject(
        map['updatedBy'],
        ApplicationClientDetailsResponse.fromMap,
      ),
    );
  }
}
