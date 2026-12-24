// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sso_connector_verification.dart';

/// Input properties used for looking up and filtering SsoConnector resources.
class const SsoConnectorState({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// Begin the verification process after creation
  final pulumi.Input<bool?>? beginVerification,

  /// Timestamp for the creation of the SSO connector
  final pulumi.Input<String?>? createdOn,

  /// Email domain of the new SSO connector
  final pulumi.Input<String?>? emailDomain,

  /// SSO Connector enabled state
  final pulumi.Input<bool?>? enabled,

  /// Timestamp for the last update of the SSO connector
  final pulumi.Input<String?>? updatedOn,

  /// Controls the display of FedRAMP language to the user during SSO login
  final pulumi.Input<bool?>? useFedrampLanguage,
  final pulumi.Input<SsoConnectorVerification?>? verification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'beginVerification': ?beginVerification,
      'createdOn': ?createdOn,
      'emailDomain': ?emailDomain,
      'enabled': ?enabled,
      'updatedOn': ?updatedOn,
      'useFedrampLanguage': ?useFedrampLanguage,
      'verification':
          ?pulumi.Input.mapOptionalInputValue<
            SsoConnectorVerification,
            Map<String, dynamic>
          >(verification, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      beginVerification: pulumi.decodeOptionalInput(
        map['beginVerification'],
        pulumi.decodeBool,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      emailDomain: pulumi.decodeOptionalInput(
        map['emailDomain'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      updatedOn: pulumi.decodeOptionalInput(
        map['updatedOn'],
        pulumi.decodeString,
      ),
      useFedrampLanguage: pulumi.decodeOptionalInput(
        map['useFedrampLanguage'],
        pulumi.decodeBool,
      ),
      verification: pulumi.decodeOptionalObjectInput(
        map['verification'],
        SsoConnectorVerification.fromMap,
      ),
    );
  }
}
