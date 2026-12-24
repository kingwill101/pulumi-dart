// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model representing Customer resource for ConnectedCache resource
class const CustomerEntityResponse({
  /// Customer resource client tenant Id of subscription.
  final pulumi.Input<String?>? clientTenantId,

  /// Customer resource contact email.
  final pulumi.Input<String?>? contactEmail,

  /// Customer resource contact full name.
  final pulumi.Input<String?>? contactName,

  /// Customer resource contact phone.
  final pulumi.Input<String?>? contactPhone,

  /// Customer resource create async operation Id.
  required final pulumi.Input<String> createAsyncOperationId,

  /// Customer resource Guid Id.
  required final pulumi.Input<String> customerId,

  /// Customer resource name.
  final pulumi.Input<String?>? customerName,

  /// Customer resource deletion async operation Id.
  required final pulumi.Input<String> deleteAsyncOperationId,

  /// Customer resource Azure fully qualified resource Id.
  final pulumi.Input<String?>? fullyQualifiedResourceId,

  /// Customer resource flag for enterprise management as boolean.
  final pulumi.Input<bool?>? isEnterpriseManaged,

  /// Customer resource entitlement flag as boolean.
  final pulumi.Input<bool?>? isEntitled,

  /// Customer resource last Azure sync timestamp.
  required final pulumi.Input<String> lastSyncWithAzureTimestamp,

  /// Customer resource Mcc release version.
  final pulumi.Input<int?>? releaseVersion,

  /// Customer resource flag for resending signup code as boolean.
  final pulumi.Input<bool?>? resendSignupCode,

  /// Customer resource flag for migration.
  final pulumi.Input<bool?>? shouldMigrate,

  /// Customer resource sync attempts.
  required final pulumi.Input<int> synchWithAzureAttemptsCount,

  /// Customer resource flag for requiring verification of signup code as boolean.
  final pulumi.Input<bool?>? verifySignupCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientTenantId': ?clientTenantId,
      'contactEmail': ?contactEmail,
      'contactName': ?contactName,
      'contactPhone': ?contactPhone,
      'createAsyncOperationId': createAsyncOperationId,
      'customerId': customerId,
      'customerName': ?customerName,
      'deleteAsyncOperationId': deleteAsyncOperationId,
      'fullyQualifiedResourceId': ?fullyQualifiedResourceId,
      'isEnterpriseManaged': ?isEnterpriseManaged,
      'isEntitled': ?isEntitled,
      'lastSyncWithAzureTimestamp': lastSyncWithAzureTimestamp,
      'releaseVersion': ?releaseVersion,
      'resendSignupCode': ?resendSignupCode,
      'shouldMigrate': ?shouldMigrate,
      'synchWithAzureAttemptsCount': synchWithAzureAttemptsCount,
      'verifySignupCode': ?verifySignupCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientTenantId: pulumi.decodeOptionalInput(
        map['clientTenantId'],
        pulumi.decodeString,
      ),
      contactEmail: pulumi.decodeOptionalInput(
        map['contactEmail'],
        pulumi.decodeString,
      ),
      contactName: pulumi.decodeOptionalInput(
        map['contactName'],
        pulumi.decodeString,
      ),
      contactPhone: pulumi.decodeOptionalInput(
        map['contactPhone'],
        pulumi.decodeString,
      ),
      createAsyncOperationId: pulumi.decodeInput(
        map['createAsyncOperationId'],
        pulumi.decodeString,
      ),
      customerId: pulumi.decodeInput(map['customerId'], pulumi.decodeString),
      customerName: pulumi.decodeOptionalInput(
        map['customerName'],
        pulumi.decodeString,
      ),
      deleteAsyncOperationId: pulumi.decodeInput(
        map['deleteAsyncOperationId'],
        pulumi.decodeString,
      ),
      fullyQualifiedResourceId: pulumi.decodeOptionalInput(
        map['fullyQualifiedResourceId'],
        pulumi.decodeString,
      ),
      isEnterpriseManaged: pulumi.decodeOptionalInput(
        map['isEnterpriseManaged'],
        pulumi.decodeBool,
      ),
      isEntitled: pulumi.decodeOptionalInput(
        map['isEntitled'],
        pulumi.decodeBool,
      ),
      lastSyncWithAzureTimestamp: pulumi.decodeInput(
        map['lastSyncWithAzureTimestamp'],
        pulumi.decodeString,
      ),
      releaseVersion: pulumi.decodeOptionalInput(
        map['releaseVersion'],
        pulumi.decodeInt,
      ),
      resendSignupCode: pulumi.decodeOptionalInput(
        map['resendSignupCode'],
        pulumi.decodeBool,
      ),
      shouldMigrate: pulumi.decodeOptionalInput(
        map['shouldMigrate'],
        pulumi.decodeBool,
      ),
      synchWithAzureAttemptsCount: pulumi.decodeInput(
        map['synchWithAzureAttemptsCount'],
        pulumi.decodeInt,
      ),
      verifySignupCode: pulumi.decodeOptionalInput(
        map['verifySignupCode'],
        pulumi.decodeBool,
      ),
    );
  }
}
