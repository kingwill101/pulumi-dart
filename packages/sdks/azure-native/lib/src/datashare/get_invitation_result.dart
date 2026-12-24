// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getInvitation.
class const GetInvitationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The expiration date for the invitation and share subscription.
  final String? expirationDate,

  /// The resource id of the azure resource
  final String? id,

  /// unique invitation id
  final String? invitationId,

  /// The status of the invitation.
  final String? invitationStatus,

  /// Name of the azure resource
  final String? name,

  /// The time the recipient responded to the invitation.
  final String? respondedAt,

  /// Gets the time at which the invitation was sent.
  final String? sentAt,

  /// System Data of the Azure resource.
  final SystemDataResponse? systemData,

  /// The target Azure AD Id. Can't be combined with email.
  final String? targetActiveDirectoryId,

  /// The email the invitation is directed to.
  final String? targetEmail,

  /// The target user or application Id that invitation is being sent to.
  /// Must be specified along TargetActiveDirectoryId. This enables sending
  /// invitations to specific users or applications in an AD tenant.
  final String? targetObjectId,

  /// Type of the azure resource
  final String? type,

  /// Email of the user who created the resource
  final String? userEmail,

  /// Name of the user who created the resource
  final String? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'expirationDate': ?expirationDate,
      'id': ?id,
      'invitationId': ?invitationId,
      'invitationStatus': ?invitationStatus,
      'name': ?name,
      'respondedAt': ?respondedAt,
      'sentAt': ?sentAt,
      'systemData': ?systemData?.toMap(),
      'targetActiveDirectoryId': ?targetActiveDirectoryId,
      'targetEmail': ?targetEmail,
      'targetObjectId': ?targetObjectId,
      'type': ?type,
      'userEmail': ?userEmail,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      expirationDate: pulumi.decodeOptional(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      invitationId: pulumi.decodeOptional(
        map['invitationId'],
        pulumi.decodeString,
      ),
      invitationStatus: pulumi.decodeOptional(
        map['invitationStatus'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      respondedAt: pulumi.decodeOptional(
        map['respondedAt'],
        pulumi.decodeString,
      ),
      sentAt: pulumi.decodeOptional(map['sentAt'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      targetActiveDirectoryId: pulumi.decodeOptional(
        map['targetActiveDirectoryId'],
        pulumi.decodeString,
      ),
      targetEmail: pulumi.decodeOptional(
        map['targetEmail'],
        pulumi.decodeString,
      ),
      targetObjectId: pulumi.decodeOptional(
        map['targetObjectId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userEmail: pulumi.decodeOptional(map['userEmail'], pulumi.decodeString),
      userName: pulumi.decodeOptional(map['userName'], pulumi.decodeString),
    );
  }
}
