// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_operation_error_response.dart';
import 'system_data_response.dart';

/// Result data returned by getUser.
class const GetUserResult({
  /// The amount of usage quota time the user gets in addition to the lab usage quota.
  final String? additionalUsageQuota,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Display name of the user, for example user's full name.
  final String? displayName,

  /// Email address of the user.
  final String? email,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Date and time when the invitation message was sent to the user.
  final String? invitationSent,

  /// State of the invitation message for the user.
  final String? invitationState,

  /// The name of the resource
  final String? name,

  /// Current provisioning state of the user resource.
  final String? provisioningState,

  /// State of the user's registration within the lab.
  final String? registrationState,

  /// Error details of last operation done on lab plan.
  final ResourceOperationErrorResponse? resourceOperationError,

  /// Metadata pertaining to creation and last modification of the user resource.
  final SystemDataResponse? systemData,

  /// How long the user has used their virtual machines in this lab.
  final String? totalUsage,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalUsageQuota': ?additionalUsageQuota,
      'azureApiVersion': ?azureApiVersion,
      'displayName': ?displayName,
      'email': ?email,
      'id': ?id,
      'invitationSent': ?invitationSent,
      'invitationState': ?invitationState,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'registrationState': ?registrationState,
      'resourceOperationError': ?resourceOperationError?.toMap(),
      'systemData': ?systemData?.toMap(),
      'totalUsage': ?totalUsage,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalUsageQuota: pulumi.decodeOptional(
        map['additionalUsageQuota'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      invitationSent: pulumi.decodeOptional(
        map['invitationSent'],
        pulumi.decodeString,
      ),
      invitationState: pulumi.decodeOptional(
        map['invitationState'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      registrationState: pulumi.decodeOptional(
        map['registrationState'],
        pulumi.decodeString,
      ),
      resourceOperationError: pulumi.decodeNullableObject(
        map['resourceOperationError'],
        ResourceOperationErrorResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      totalUsage: pulumi.decodeOptional(map['totalUsage'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
