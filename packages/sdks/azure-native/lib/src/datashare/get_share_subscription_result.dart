// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getShareSubscription.
class const GetShareSubscriptionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Time at which the share subscription was created.
  final String? createdAt,

  /// The expiration date of the share subscription.
  final String? expirationDate,

  /// The resource id of the azure resource
  final String? id,

  /// The invitation id.
  final String? invitationId,

  /// Name of the azure resource
  final String? name,

  /// Email of the provider who created the resource
  final String? providerEmail,

  /// Name of the provider who created the resource
  final String? providerName,

  /// Tenant name of the provider who created the resource
  final String? providerTenantName,

  /// Provisioning state of the share subscription
  final String? provisioningState,

  /// Description of share
  final String? shareDescription,

  /// Kind of share
  final String? shareKind,

  /// Name of the share
  final String? shareName,

  /// Gets the current status of share subscription.
  final String? shareSubscriptionStatus,

  /// Terms of a share
  final String? shareTerms,

  /// Source share location.
  final String? sourceShareLocation,

  /// System Data of the Azure resource.
  final SystemDataResponse? systemData,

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
      'createdAt': ?createdAt,
      'expirationDate': ?expirationDate,
      'id': ?id,
      'invitationId': ?invitationId,
      'name': ?name,
      'providerEmail': ?providerEmail,
      'providerName': ?providerName,
      'providerTenantName': ?providerTenantName,
      'provisioningState': ?provisioningState,
      'shareDescription': ?shareDescription,
      'shareKind': ?shareKind,
      'shareName': ?shareName,
      'shareSubscriptionStatus': ?shareSubscriptionStatus,
      'shareTerms': ?shareTerms,
      'sourceShareLocation': ?sourceShareLocation,
      'systemData': ?systemData?.toMap(),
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
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      expirationDate: pulumi.decodeOptional(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      invitationId: pulumi.decodeOptional(
        map['invitationId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      providerEmail: pulumi.decodeOptional(
        map['providerEmail'],
        pulumi.decodeString,
      ),
      providerName: pulumi.decodeOptional(
        map['providerName'],
        pulumi.decodeString,
      ),
      providerTenantName: pulumi.decodeOptional(
        map['providerTenantName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      shareDescription: pulumi.decodeOptional(
        map['shareDescription'],
        pulumi.decodeString,
      ),
      shareKind: pulumi.decodeOptional(map['shareKind'], pulumi.decodeString),
      shareName: pulumi.decodeOptional(map['shareName'], pulumi.decodeString),
      shareSubscriptionStatus: pulumi.decodeOptional(
        map['shareSubscriptionStatus'],
        pulumi.decodeString,
      ),
      shareTerms: pulumi.decodeOptional(map['shareTerms'], pulumi.decodeString),
      sourceShareLocation: pulumi.decodeOptional(
        map['sourceShareLocation'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userEmail: pulumi.decodeOptional(map['userEmail'], pulumi.decodeString),
      userName: pulumi.decodeOptional(map['userName'], pulumi.decodeString),
    );
  }
}
