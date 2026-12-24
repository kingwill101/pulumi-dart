// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logic_get_integration_account_session_args_doc}
/// Arguments for getIntegrationAccountSession.
/// {@endtemplate}
/// {@macro pulumi_logic_get_integration_account_session_args_doc}
class const GetIntegrationAccountSessionArgs({
  /// The integration account name.
  required final pulumi.Input<String> integrationAccountName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The integration account session name.
  required final pulumi.Input<String> sessionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'integrationAccountName': integrationAccountName,
      'resourceGroupName': resourceGroupName,
      'sessionName': sessionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sessionName: pulumi.decodeInput(map['sessionName'], pulumi.decodeString),
    );
  }
}
