// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logic_get_integration_account_map_args_doc}
/// Arguments for getIntegrationAccountMap.
/// {@endtemplate}
/// {@macro pulumi_logic_get_integration_account_map_args_doc}
class const GetIntegrationAccountMapArgs({
  /// The integration account name.
  required final pulumi.Input<String> integrationAccountName,

  /// The integration account map name.
  required final pulumi.Input<String> mapName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'integrationAccountName': integrationAccountName,
      'mapName': mapName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      mapName: pulumi.decodeInput(map['mapName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
