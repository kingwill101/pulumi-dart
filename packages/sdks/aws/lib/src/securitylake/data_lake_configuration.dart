// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_lake_configuration_encryption_configuration.dart';
import 'data_lake_configuration_lifecycle_configuration.dart';
import 'data_lake_configuration_replication_configuration.dart';

class const DataLakeConfiguration({
  /// Provides encryption details of Amazon Security Lake object.
  final pulumi.Input<List<DataLakeConfigurationEncryptionConfiguration>?>?
  encryptionConfigurations,

  /// Provides lifecycle details of Amazon Security Lake object.
  final pulumi.Input<DataLakeConfigurationLifecycleConfiguration?>?
  lifecycleConfiguration,

  /// The AWS Regions where Security Lake is automatically enabled.
  required final pulumi.Input<String> region,

  /// Provides replication details of Amazon Security Lake object.
  final pulumi.Input<DataLakeConfigurationReplicationConfiguration?>?
  replicationConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataLakeConfigurationEncryptionConfiguration>,
            List<Map<String, dynamic>>
          >(
            encryptionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  DataLakeConfigurationEncryptionConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lifecycleConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DataLakeConfigurationLifecycleConfiguration,
            Map<String, dynamic>
          >(lifecycleConfiguration, (value) => value.toMap()),
      'region': region,
      'replicationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DataLakeConfigurationReplicationConfiguration,
            Map<String, dynamic>
          >(replicationConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionConfigurations: pulumi.decodeOptionalInput(
        map['encryptionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          DataLakeConfigurationEncryptionConfiguration.fromMap,
        ),
      ),
      lifecycleConfiguration: pulumi.decodeOptionalObjectInput(
        map['lifecycleConfiguration'],
        DataLakeConfigurationLifecycleConfiguration.fromMap,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      replicationConfiguration: pulumi.decodeOptionalObjectInput(
        map['replicationConfiguration'],
        DataLakeConfigurationReplicationConfiguration.fromMap,
      ),
    );
  }
}
