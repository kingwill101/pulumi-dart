// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'batch_configuration_properties.dart';

/// {@template pulumi_logic_integration_account_batch_configuration_args_doc}
/// The set of arguments for IntegrationAccountBatchConfiguration.
/// {@endtemplate}
/// {@macro pulumi_logic_integration_account_batch_configuration_args_doc}
class const IntegrationAccountBatchConfigurationArgs({
  /// The batch configuration name.
  final pulumi.Input<String?>? batchConfigurationName,

  /// The integration account name.
  required final pulumi.Input<String> integrationAccountName,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The batch configuration properties.
  required final pulumi.Input<BatchConfigurationProperties> properties,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchConfigurationName': ?batchConfigurationName,
      'integrationAccountName': integrationAccountName,
      'location': ?location,
      'properties':
          pulumi.Input.mapInputValue<
            BatchConfigurationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchConfigurationName: pulumi.decodeOptionalInput(
        map['batchConfigurationName'],
        pulumi.decodeString,
      ),
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        BatchConfigurationProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
