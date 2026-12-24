// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'broker_configuration.dart';
import 'broker_encryption_options.dart';
import 'broker_ldap_server_metadata.dart';
import 'broker_logs.dart';
import 'broker_maintenance_window_start_time.dart';
import 'broker_user.dart';

/// {@template pulumi_mq_broker_broker_args_doc}
/// The set of arguments for Broker.
/// {@endtemplate}
/// {@macro pulumi_mq_broker_broker_args_doc}
class const BrokerArgs({
  /// Whether to apply broker modifications immediately. Default is `false`.
  final pulumi.Input<bool?>? applyImmediately,

  /// Authentication strategy used to secure the broker. Valid values are `simple` and `ldap`. `ldap` is not supported for `engineType` `RabbitMQ`.
  final pulumi.Input<String?>? authenticationStrategy,

  /// Whether to automatically upgrade to new minor versions of brokers as Amazon MQ makes releases available.
  final pulumi.Input<bool?>? autoMinorVersionUpgrade,

  /// Name of the broker.
  final pulumi.Input<String?>? brokerName,

  /// Configuration block for broker configuration. Applies to `engineType` of `ActiveMQ` and `RabbitMQ` only. Detailed below.
  final pulumi.Input<BrokerConfiguration?>? configuration,

  /// Whether this broker is part of a data replication pair. Valid values are `CRDR` and `NONE`.
  final pulumi.Input<String?>? dataReplicationMode,

  /// ARN of the primary broker used to replicate data in a data replication pair. Required when `dataReplicationMode` is `CRDR`.
  final pulumi.Input<String?>? dataReplicationPrimaryBrokerArn,

  /// Deployment mode of the broker. Valid values are `SINGLE_INSTANCE`, `ACTIVE_STANDBY_MULTI_AZ`, and `CLUSTER_MULTI_AZ`. Default is `SINGLE_INSTANCE`.
  final pulumi.Input<String?>? deploymentMode,

  /// Configuration block containing encryption options. Detailed below.
  final pulumi.Input<BrokerEncryptionOptions?>? encryptionOptions,

  /// Type of broker engine. Valid values are `ActiveMQ` and `RabbitMQ`.
  required final pulumi.Input<String> engineType,

  /// Version of the broker engine.
  required final pulumi.Input<String> engineVersion,

  /// Broker's instance type. For example, `mq.t3.micro`, `mq.m5.large`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> hostInstanceType,

  /// Configuration block for the LDAP server used to authenticate and authorize connections. Not supported for `engineType` `RabbitMQ`. Detailed below.
  final pulumi.Input<BrokerLdapServerMetadata?>? ldapServerMetadata,

  /// Configuration block for the logging configuration. Detailed below.
  final pulumi.Input<BrokerLogs?>? logs,

  /// Configuration block for the maintenance window start time. Detailed below.
  final pulumi.Input<BrokerMaintenanceWindowStartTime?>?
  maintenanceWindowStartTime,

  /// Whether to enable connections from applications outside of the VPC that hosts the broker's subnets.
  final pulumi.Input<bool?>? publiclyAccessible,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Set of [AWS RAM](https://docs.aws.amazon.com/ram/latest/userguide/what-is.html) resource share ARNs that grant the broker access to shared resources for [private networking](https://aws.amazon.com/blogs/big-data/introducing-private-networking-for-amazon-mq-for-rabbitmq/). Applies to `engineType` of `RabbitMQ` only. Because Amazon MQ applies resource shares during a reboot, set `applyImmediately` to `true` for changes to take effect without waiting for the next maintenance window.
  final pulumi.Input<List<String>?>? resourceShareArns,

  /// List of security group IDs assigned to the broker.
  final pulumi.Input<List<String>?>? securityGroups,

  /// Storage type of the broker. For `engineType` `ActiveMQ`, valid values are `efs` and `ebs` (AWS-default is `efs`). For `engineType` `RabbitMQ`, only `ebs` is supported. When using `ebs`, only the `mq.m5` broker instance type family is supported.
  final pulumi.Input<String?>? storageType,

  /// List of subnet IDs in which to launch the broker. A `SINGLE_INSTANCE` deployment requires one subnet. An `ACTIVE_STANDBY_MULTI_AZ` deployment requires multiple subnets.
  final pulumi.Input<List<String>?>? subnetIds,

  /// Map of tags to assign to the broker. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Configuration block for broker users. For `engineType` of `RabbitMQ`, Amazon MQ does not return broker users preventing this resource from making user updates and drift detection. Detailed below.
  final pulumi.Input<List<BrokerUser>?>? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyImmediately': ?applyImmediately,
      'authenticationStrategy': ?authenticationStrategy,
      'autoMinorVersionUpgrade': ?autoMinorVersionUpgrade,
      'brokerName': ?brokerName,
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'dataReplicationMode': ?dataReplicationMode,
      'dataReplicationPrimaryBrokerArn': ?dataReplicationPrimaryBrokerArn,
      'deploymentMode': ?deploymentMode,
      'encryptionOptions':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerEncryptionOptions,
            Map<String, dynamic>
          >(encryptionOptions, (value) => value.toMap()),
      'engineType': engineType,
      'engineVersion': engineVersion,
      'hostInstanceType': hostInstanceType,
      'ldapServerMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerLdapServerMetadata,
            Map<String, dynamic>
          >(ldapServerMetadata, (value) => value.toMap()),
      'logs':
          ?pulumi.Input.mapOptionalInputValue<BrokerLogs, Map<String, dynamic>>(
            logs,
            (value) => value.toMap(),
          ),
      'maintenanceWindowStartTime':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerMaintenanceWindowStartTime,
            Map<String, dynamic>
          >(maintenanceWindowStartTime, (value) => value.toMap()),
      'publiclyAccessible': ?publiclyAccessible,
      'region': ?region,
      'resourceShareArns': ?resourceShareArns,
      'securityGroups': ?securityGroups,
      'storageType': ?storageType,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'users':
          ?pulumi.Input.mapOptionalInputValue<
            List<BrokerUser>,
            List<Map<String, dynamic>>
          >(
            users,
            (value) =>
                pulumi.Input.encodeList<BrokerUser, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyImmediately: pulumi.decodeOptionalInput(
        map['applyImmediately'],
        pulumi.decodeBool,
      ),
      authenticationStrategy: pulumi.decodeOptionalInput(
        map['authenticationStrategy'],
        pulumi.decodeString,
      ),
      autoMinorVersionUpgrade: pulumi.decodeOptionalInput(
        map['autoMinorVersionUpgrade'],
        pulumi.decodeBool,
      ),
      brokerName: pulumi.decodeOptionalInput(
        map['brokerName'],
        pulumi.decodeString,
      ),
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        BrokerConfiguration.fromMap,
      ),
      dataReplicationMode: pulumi.decodeOptionalInput(
        map['dataReplicationMode'],
        pulumi.decodeString,
      ),
      dataReplicationPrimaryBrokerArn: pulumi.decodeOptionalInput(
        map['dataReplicationPrimaryBrokerArn'],
        pulumi.decodeString,
      ),
      deploymentMode: pulumi.decodeOptionalInput(
        map['deploymentMode'],
        pulumi.decodeString,
      ),
      encryptionOptions: pulumi.decodeOptionalObjectInput(
        map['encryptionOptions'],
        BrokerEncryptionOptions.fromMap,
      ),
      engineType: pulumi.decodeInput(map['engineType'], pulumi.decodeString),
      engineVersion: pulumi.decodeInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      hostInstanceType: pulumi.decodeInput(
        map['hostInstanceType'],
        pulumi.decodeString,
      ),
      ldapServerMetadata: pulumi.decodeOptionalObjectInput(
        map['ldapServerMetadata'],
        BrokerLdapServerMetadata.fromMap,
      ),
      logs: pulumi.decodeOptionalObjectInput(map['logs'], BrokerLogs.fromMap),
      maintenanceWindowStartTime: pulumi.decodeOptionalObjectInput(
        map['maintenanceWindowStartTime'],
        BrokerMaintenanceWindowStartTime.fromMap,
      ),
      publiclyAccessible: pulumi.decodeOptionalInput(
        map['publiclyAccessible'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceShareArns: pulumi.decodeOptionalInput(
        map['resourceShareArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityGroups: pulumi.decodeOptionalInput(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storageType: pulumi.decodeOptionalInput(
        map['storageType'],
        pulumi.decodeString,
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      users: pulumi.decodeOptionalInput(
        map['users'],
        (value) => pulumi.decodeObjectList(value, BrokerUser.fromMap),
      ),
    );
  }
}
