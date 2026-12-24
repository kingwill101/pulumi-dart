// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_sso_connectors_result_verification.dart';

class const GetSsoConnectorsResult({
  /// Timestamp for the creation of the SSO connector
  required final pulumi.Input<String> createdOn,
  required final pulumi.Input<String> emailDomain,
  required final pulumi.Input<bool> enabled,

  /// SSO Connector identifier tag.
  required final pulumi.Input<String> id,

  /// Timestamp for the last update of the SSO connector
  required final pulumi.Input<String> updatedOn,

  /// Controls the display of FedRAMP language to the user during SSO login
  required final pulumi.Input<bool> useFedrampLanguage,
  required final pulumi.Input<GetSsoConnectorsResultVerification> verification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': createdOn,
      'emailDomain': emailDomain,
      'enabled': enabled,
      'id': id,
      'updatedOn': updatedOn,
      'useFedrampLanguage': useFedrampLanguage,
      'verification':
          pulumi.Input.mapInputValue<
            GetSsoConnectorsResultVerification,
            Map<String, dynamic>
          >(verification, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      emailDomain: pulumi.decodeInput(map['emailDomain'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      updatedOn: pulumi.decodeInput(map['updatedOn'], pulumi.decodeString),
      useFedrampLanguage: pulumi.decodeInput(
        map['useFedrampLanguage'],
        pulumi.decodeBool,
      ),
      verification: pulumi.decodeObjectInput(
        map['verification'],
        GetSsoConnectorsResultVerification.fromMap,
      ),
    );
  }
}
