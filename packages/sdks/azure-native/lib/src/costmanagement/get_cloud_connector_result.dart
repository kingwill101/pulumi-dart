// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_collection_info_response.dart';

/// Result data returned by getCloudConnector.
class const GetCloudConnectorResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Connector billing model
  final String? billingModel,

  /// Collection information
  final ConnectorCollectionInfoResponse? collectionInfo,

  /// Connector definition creation datetime
  final String? createdOn,

  /// Credentials authentication key (eg AWS ARN)
  final String? credentialsKey,

  /// Number of days remaining of trial
  final int? daysTrialRemaining,

  /// Default ManagementGroupId
  final String? defaultManagementGroupId,

  /// Connector DisplayName
  final String? displayName,

  /// Associated ExternalBillingAccountId
  final String? externalBillingAccountId,

  /// Connector id
  final String? id,

  /// Connector kind (eg aws)
  final String? kind,

  /// Connector last modified datetime
  final String? modifiedOn,

  /// Connector name
  final String? name,

  /// The display name of the providerBillingAccountId as defined on the external provider
  final String? providerBillingAccountDisplayName,

  /// Connector providerBillingAccountId, determined from credentials (eg AWS Consolidated account number)
  final String? providerBillingAccountId,

  /// Identifying source report. (For AWS this is a CUR report name, defined with Daily and with Resources)
  final String? reportId,

  /// Connector status
  final String? status,

  /// Billing SubscriptionId
  final String? subscriptionId,

  /// Connector type
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'billingModel': ?billingModel,
      'collectionInfo': ?collectionInfo?.toMap(),
      'createdOn': ?createdOn,
      'credentialsKey': ?credentialsKey,
      'daysTrialRemaining': ?daysTrialRemaining,
      'defaultManagementGroupId': ?defaultManagementGroupId,
      'displayName': ?displayName,
      'externalBillingAccountId': ?externalBillingAccountId,
      'id': ?id,
      'kind': ?kind,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'providerBillingAccountDisplayName': ?providerBillingAccountDisplayName,
      'providerBillingAccountId': ?providerBillingAccountId,
      'reportId': ?reportId,
      'status': ?status,
      'subscriptionId': ?subscriptionId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      billingModel: pulumi.decodeOptional(
        map['billingModel'],
        pulumi.decodeString,
      ),
      collectionInfo: pulumi.decodeNullableObject(
        map['collectionInfo'],
        ConnectorCollectionInfoResponse.fromMap,
      ),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      credentialsKey: pulumi.decodeOptional(
        map['credentialsKey'],
        pulumi.decodeString,
      ),
      daysTrialRemaining: pulumi.decodeOptional(
        map['daysTrialRemaining'],
        pulumi.decodeInt,
      ),
      defaultManagementGroupId: pulumi.decodeOptional(
        map['defaultManagementGroupId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      externalBillingAccountId: pulumi.decodeOptional(
        map['externalBillingAccountId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      providerBillingAccountDisplayName: pulumi.decodeOptional(
        map['providerBillingAccountDisplayName'],
        pulumi.decodeString,
      ),
      providerBillingAccountId: pulumi.decodeOptional(
        map['providerBillingAccountId'],
        pulumi.decodeString,
      ),
      reportId: pulumi.decodeOptional(map['reportId'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      subscriptionId: pulumi.decodeOptional(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
