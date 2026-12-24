// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model representing Customer resource for ConnectedCache resource
class const CustomerEntity({
  /// Customer resource client tenant Id of subscription.
  final pulumi.Input<String?>? clientTenantId,

  /// Customer resource contact email.
  final pulumi.Input<String?>? contactEmail,

  /// Customer resource contact full name.
  final pulumi.Input<String?>? contactName,

  /// Customer resource contact phone.
  final pulumi.Input<String?>? contactPhone,

  /// Customer resource name.
  final pulumi.Input<String?>? customerName,

  /// Customer resource Azure fully qualified resource Id.
  final pulumi.Input<String?>? fullyQualifiedResourceId,

  /// Customer resource flag for enterprise management as boolean.
  final pulumi.Input<bool?>? isEnterpriseManaged,

  /// Customer resource entitlement flag as boolean.
  final pulumi.Input<bool?>? isEntitled,

  /// Customer resource Mcc release version.
  final pulumi.Input<int?>? releaseVersion,

  /// Customer resource flag for resending signup code as boolean.
  final pulumi.Input<bool?>? resendSignupCode,

  /// Customer resource flag for migration.
  final pulumi.Input<bool?>? shouldMigrate,

  /// Customer resource flag for requiring verification of signup code as boolean.
  final pulumi.Input<bool?>? verifySignupCode,

  /// Customer resource phrase for verifying signup.
  final pulumi.Input<String?>? verifySignupPhrase,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientTenantId': ?clientTenantId,
      'contactEmail': ?contactEmail,
      'contactName': ?contactName,
      'contactPhone': ?contactPhone,
      'customerName': ?customerName,
      'fullyQualifiedResourceId': ?fullyQualifiedResourceId,
      'isEnterpriseManaged': ?isEnterpriseManaged,
      'isEntitled': ?isEntitled,
      'releaseVersion': ?releaseVersion,
      'resendSignupCode': ?resendSignupCode,
      'shouldMigrate': ?shouldMigrate,
      'verifySignupCode': ?verifySignupCode,
      'verifySignupPhrase': ?verifySignupPhrase,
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
      customerName: pulumi.decodeOptionalInput(
        map['customerName'],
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
      verifySignupCode: pulumi.decodeOptionalInput(
        map['verifySignupCode'],
        pulumi.decodeBool,
      ),
      verifySignupPhrase: pulumi.decodeOptionalInput(
        map['verifySignupPhrase'],
        pulumi.decodeString,
      ),
    );
  }
}
