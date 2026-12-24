// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_sso_connector_get_sso_connector_args_doc}
/// Arguments for getSsoConnector.
/// {@endtemplate}
/// {@macro pulumi_index_get_sso_connector_get_sso_connector_args_doc}
class const GetSsoConnectorArgs({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// SSO Connector identifier tag.
  required final pulumi.Input<String> ssoConnectorId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'ssoConnectorId': ssoConnectorId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      ssoConnectorId: pulumi.decodeInput(
        map['ssoConnectorId'],
        pulumi.decodeString,
      ),
    );
  }
}
