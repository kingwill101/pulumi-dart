// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_account_batch_configuration_release_criteria.dart';

/// {@template pulumi_logicapps_integration_account_batch_configuration_integration_account_batch_configuration_args_doc}
/// The set of arguments for IntegrationAccountBatchConfiguration.
/// {@endtemplate}
/// {@macro pulumi_logicapps_integration_account_batch_configuration_integration_account_batch_configuration_args_doc}
class const IntegrationAccountBatchConfigurationArgs({
  /// The batch group name of the Logic App Integration Batch Configuration. Changing this forces a new resource to be created.
  required final pulumi.Input<String> batchGroupName,

  /// The name of the Logic App Integration Account. Changing this forces a new resource to be created.
  required final pulumi.Input<String> integrationAccountName,

  /// A JSON mapping of any Metadata for this Logic App Integration Account Batch Configuration.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The name which should be used for this Logic App Integration Account Batch Configuration. Only Alphanumeric characters allowed. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `releaseCriteria` block as documented below, which is used to select the criteria to meet before processing each batch.
  required final pulumi.Input<
    IntegrationAccountBatchConfigurationReleaseCriteria
  >
  releaseCriteria,

  /// The name of the Resource Group where the Logic App Integration Account Batch Configuration should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchGroupName': batchGroupName,
      'integrationAccountName': integrationAccountName,
      'metadata': ?metadata,
      'name': ?name,
      'releaseCriteria':
          pulumi.Input.mapInputValue<
            IntegrationAccountBatchConfigurationReleaseCriteria,
            Map<String, dynamic>
          >(releaseCriteria, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchGroupName: pulumi.decodeInput(
        map['batchGroupName'],
        pulumi.decodeString,
      ),
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      releaseCriteria: pulumi.decodeObjectInput(
        map['releaseCriteria'],
        IntegrationAccountBatchConfigurationReleaseCriteria.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
