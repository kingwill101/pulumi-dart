// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_sso_connector_verification.dart';

/// Result data returned by getSsoConnector.
class const GetSsoConnectorResult({
  /// Account identifier tag.
  final String? accountId,

  /// Timestamp for the creation of the SSO connector
  final String? createdOn,
  final String? emailDomain,
  final bool? enabled,

  /// SSO Connector identifier tag.
  final String? id,

  /// SSO Connector identifier tag.
  final String? ssoConnectorId,

  /// Timestamp for the last update of the SSO connector
  final String? updatedOn,

  /// Controls the display of FedRAMP language to the user during SSO login
  final bool? useFedrampLanguage,
  final GetSsoConnectorVerification? verification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdOn': ?createdOn,
      'emailDomain': ?emailDomain,
      'enabled': ?enabled,
      'id': ?id,
      'ssoConnectorId': ?ssoConnectorId,
      'updatedOn': ?updatedOn,
      'useFedrampLanguage': ?useFedrampLanguage,
      'verification': ?verification?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      emailDomain: pulumi.decodeOptional(
        map['emailDomain'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ssoConnectorId: pulumi.decodeOptional(
        map['ssoConnectorId'],
        pulumi.decodeString,
      ),
      updatedOn: pulumi.decodeOptional(map['updatedOn'], pulumi.decodeString),
      useFedrampLanguage: pulumi.decodeOptional(
        map['useFedrampLanguage'],
        pulumi.decodeBool,
      ),
      verification: pulumi.decodeNullableObject(
        map['verification'],
        GetSsoConnectorVerification.fromMap,
      ),
    );
  }
}
