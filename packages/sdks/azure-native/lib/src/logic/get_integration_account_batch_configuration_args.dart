// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logic_get_integration_account_batch_configuration_args_doc}
/// Arguments for getIntegrationAccountBatchConfiguration.
/// {@endtemplate}
/// {@macro pulumi_logic_get_integration_account_batch_configuration_args_doc}
class const GetIntegrationAccountBatchConfigurationArgs({
  /// The batch configuration name.
  required final pulumi.Input<String> batchConfigurationName,

  /// The integration account name.
  required final pulumi.Input<String> integrationAccountName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchConfigurationName': batchConfigurationName,
      'integrationAccountName': integrationAccountName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchConfigurationName: pulumi.decodeInput(
        map['batchConfigurationName'],
        pulumi.decodeString,
      ),
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
