// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_sso_connector_sso_connector_args_doc}
/// The set of arguments for SsoConnector.
/// {@endtemplate}
/// {@macro pulumi_index_sso_connector_sso_connector_args_doc}
class const SsoConnectorArgs({
  /// Account identifier tag.
  required final pulumi.Input<String> accountId,

  /// Begin the verification process after creation
  final pulumi.Input<bool?>? beginVerification,

  /// Email domain of the new SSO connector
  required final pulumi.Input<String> emailDomain,

  /// SSO Connector enabled state
  final pulumi.Input<bool?>? enabled,

  /// Controls the display of FedRAMP language to the user during SSO login
  final pulumi.Input<bool?>? useFedrampLanguage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'beginVerification': ?beginVerification,
      'emailDomain': emailDomain,
      'enabled': ?enabled,
      'useFedrampLanguage': ?useFedrampLanguage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      beginVerification: pulumi.decodeOptionalInput(
        map['beginVerification'],
        pulumi.decodeBool,
      ),
      emailDomain: pulumi.decodeInput(map['emailDomain'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      useFedrampLanguage: pulumi.decodeOptionalInput(
        map['useFedrampLanguage'],
        pulumi.decodeBool,
      ),
    );
  }
}
