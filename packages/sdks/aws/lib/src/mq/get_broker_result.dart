// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_broker_configuration.dart';
import 'get_broker_encryption_option.dart';
import 'get_broker_instance.dart';
import 'get_broker_ldap_server_metadata.dart';
import 'get_broker_logs.dart';
import 'get_broker_maintenance_window_start_time.dart';
import 'get_broker_shared_resource.dart';
import 'get_broker_user.dart';

/// Result data returned by getBroker.
class const GetBrokerResult({
  /// ARN of the broker.
  final String? arn,

  /// Authentication strategy used to secure the broker.
  final String? authenticationStrategy,

  /// Whether to automatically upgrade to new minor versions of brokers as Amazon MQ makes releases available.
  final bool? autoMinorVersionUpgrade,
  final String? brokerId,
  final String? brokerName,

  /// Configuration block for broker configuration. See `configuration` Block below.
  final GetBrokerConfiguration? configuration,

  /// Deployment mode of the broker.
  final String? deploymentMode,

  /// Configuration block containing encryption options. See `encryptionOptions` Block below.
  final List<GetBrokerEncryptionOption>? encryptionOptions,

  /// Type of broker engine.
  final String? engineType,

  /// Version of the broker engine.
  final String? engineVersion,

  /// Broker's instance type.
  final String? hostInstanceType,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// List of information about allocated brokers (both active & standby). See `instances` Block below.
  final List<GetBrokerInstance>? instances,

  /// Configuration block for the LDAP server used to authenticate and authorize connections to the broker. See `ldapServerMetadata` Block below.
  final List<GetBrokerLdapServerMetadata>? ldapServerMetadatas,

  /// Configuration block for the logging configuration of the broker. See `logs` Block below.
  final GetBrokerLogs? logs,

  /// Configuration block for the maintenance window start time. See `maintenanceWindowStartTime` Block below.
  final GetBrokerMaintenanceWindowStartTime? maintenanceWindowStartTime,

  /// Whether to enable connections from applications outside of the VPC that hosts the broker's subnets.
  final bool? publiclyAccessible,
  final String? region,

  /// Set of AWS RAM resource share ARNs that grant the broker access to shared resources for private networking. Only populated for `engineType` of `RabbitMQ`.
  final List<String>? resourceShareArns,

  /// List of security group IDs assigned to the broker.
  final List<String>? securityGroups,

  /// List of resources shared with the broker. See `sharedResources` Block below. Only populated for `engineType` of `RabbitMQ`.
  final List<GetBrokerSharedResource>? sharedResources,

  /// Storage type of the broker.
  final String? storageType,

  /// List of subnet IDs in which to launch the broker.
  final List<String>? subnetIds,

  /// Map of tags assigned to the broker.
  final Map<String, String>? tags,

  /// Configuration block for broker users. See `user` Block below.
  final List<GetBrokerUser>? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'authenticationStrategy': ?authenticationStrategy,
      'autoMinorVersionUpgrade': ?autoMinorVersionUpgrade,
      'brokerId': ?brokerId,
      'brokerName': ?brokerName,
      'configuration': ?configuration?.toMap(),
      'deploymentMode': ?deploymentMode,
      'encryptionOptions': ?switch (encryptionOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBrokerEncryptionOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'engineType': ?engineType,
      'engineVersion': ?engineVersion,
      'hostInstanceType': ?hostInstanceType,
      'id': ?id,
      'instances': ?switch (instances) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBrokerInstance, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'ldapServerMetadatas': ?switch (ldapServerMetadatas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBrokerLdapServerMetadata,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'logs': ?logs?.toMap(),
      'maintenanceWindowStartTime': ?maintenanceWindowStartTime?.toMap(),
      'publiclyAccessible': ?publiclyAccessible,
      'region': ?region,
      'resourceShareArns': ?resourceShareArns,
      'securityGroups': ?securityGroups,
      'sharedResources': ?switch (sharedResources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBrokerSharedResource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'storageType': ?storageType,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'users': ?switch (users) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBrokerUser, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      authenticationStrategy: pulumi.decodeOptional(
        map['authenticationStrategy'],
        pulumi.decodeString,
      ),
      autoMinorVersionUpgrade: pulumi.decodeOptional(
        map['autoMinorVersionUpgrade'],
        pulumi.decodeBool,
      ),
      brokerId: pulumi.decodeOptional(map['brokerId'], pulumi.decodeString),
      brokerName: pulumi.decodeOptional(map['brokerName'], pulumi.decodeString),
      configuration: pulumi.decodeNullableObject(
        map['configuration'],
        GetBrokerConfiguration.fromMap,
      ),
      deploymentMode: pulumi.decodeOptional(
        map['deploymentMode'],
        pulumi.decodeString,
      ),
      encryptionOptions: pulumi.decodeOptional(
        map['encryptionOptions'],
        (value) =>
            pulumi.decodeObjectList(value, GetBrokerEncryptionOption.fromMap),
      ),
      engineType: pulumi.decodeOptional(map['engineType'], pulumi.decodeString),
      engineVersion: pulumi.decodeOptional(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      hostInstanceType: pulumi.decodeOptional(
        map['hostInstanceType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instances: pulumi.decodeOptional(
        map['instances'],
        (value) => pulumi.decodeObjectList(value, GetBrokerInstance.fromMap),
      ),
      ldapServerMetadatas: pulumi.decodeOptional(
        map['ldapServerMetadatas'],
        (value) =>
            pulumi.decodeObjectList(value, GetBrokerLdapServerMetadata.fromMap),
      ),
      logs: pulumi.decodeNullableObject(map['logs'], GetBrokerLogs.fromMap),
      maintenanceWindowStartTime: pulumi.decodeNullableObject(
        map['maintenanceWindowStartTime'],
        GetBrokerMaintenanceWindowStartTime.fromMap,
      ),
      publiclyAccessible: pulumi.decodeOptional(
        map['publiclyAccessible'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resourceShareArns: pulumi.decodeOptional(
        map['resourceShareArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityGroups: pulumi.decodeOptional(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sharedResources: pulumi.decodeOptional(
        map['sharedResources'],
        (value) =>
            pulumi.decodeObjectList(value, GetBrokerSharedResource.fromMap),
      ),
      storageType: pulumi.decodeOptional(
        map['storageType'],
        pulumi.decodeString,
      ),
      subnetIds: pulumi.decodeOptional(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      users: pulumi.decodeOptional(
        map['users'],
        (value) => pulumi.decodeObjectList(value, GetBrokerUser.fromMap),
      ),
    );
  }
}
