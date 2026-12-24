// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_source_dynamodb_config_delta_sync_config.dart';

class const DataSourceDynamodbConfig({
  /// DeltaSyncConfig for a versioned data source. See `deltaSyncConfig` Block for details.
  final pulumi.Input<DataSourceDynamodbConfigDeltaSyncConfig?>? deltaSyncConfig,

  /// AWS region of the DynamoDB table. Defaults to current region.
  final pulumi.Input<String?>? region,

  /// Name of the DynamoDB table.
  required final pulumi.Input<String> tableName,

  /// Set to `true` to use Amazon Cognito credentials with this data source.
  final pulumi.Input<bool?>? useCallerCredentials,

  /// Detects Conflict Detection and Resolution with this data source.
  final pulumi.Input<bool?>? versioned,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deltaSyncConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceDynamodbConfigDeltaSyncConfig,
            Map<String, dynamic>
          >(deltaSyncConfig, (value) => value.toMap()),
      'region': ?region,
      'tableName': tableName,
      'useCallerCredentials': ?useCallerCredentials,
      'versioned': ?versioned,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deltaSyncConfig: pulumi.decodeOptionalObjectInput(
        map['deltaSyncConfig'],
        DataSourceDynamodbConfigDeltaSyncConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
      useCallerCredentials: pulumi.decodeOptionalInput(
        map['useCallerCredentials'],
        pulumi.decodeBool,
      ),
      versioned: pulumi.decodeOptionalInput(
        map['versioned'],
        pulumi.decodeBool,
      ),
    );
  }
}
