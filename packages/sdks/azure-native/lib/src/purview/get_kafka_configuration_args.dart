// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_purview_get_kafka_configuration_args_doc}
/// Arguments for getKafkaConfiguration.
/// {@endtemplate}
/// {@macro pulumi_purview_get_kafka_configuration_args_doc}
class const GetKafkaConfigurationArgs({
  /// The name of the account.
  required final pulumi.Input<String> accountName,

  /// Name of kafka configuration.
  required final pulumi.Input<String> kafkaConfigurationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'kafkaConfigurationName': kafkaConfigurationName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      kafkaConfigurationName: pulumi.decodeInput(
        map['kafkaConfigurationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
