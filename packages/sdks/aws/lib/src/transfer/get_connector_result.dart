// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connector_as2_config.dart';
import 'get_connector_egress_config.dart';
import 'get_connector_sftp_config.dart';

/// Result data returned by getConnector.
class const GetConnectorResult({
  /// ARN of the AWS Identity and Access Management role.
  final String? accessRole,

  /// ARN of the Connector.
  final String? arn,

  /// Structure containing the parameters for an AS2 connector object. Contains the following attributes:
  final List<GetConnectorAs2Config>? as2Configs,

  /// Egress configuration for the connector. Contains the following attributes:
  final List<GetConnectorEgressConfig>? egressConfigs,
  final String? id,

  /// ARN of the IAM role that allows a connector to turn on CloudWatch logging for Amazon S3 events.
  final String? loggingRole,
  final String? region,

  /// Name of security policy.
  final String? securityPolicyName,

  /// List of egress IP addresses.
  final List<String>? serviceManagedEgressIpAddresses,

  /// Object containing the following attributes:
  final List<GetConnectorSftpConfig>? sftpConfigs,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,

  /// URL of the partner's AS2 or SFTP endpoint.
  final String? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessRole': ?accessRole,
      'arn': ?arn,
      'as2Configs': ?switch (as2Configs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetConnectorAs2Config, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'egressConfigs': ?switch (egressConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConnectorEgressConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'loggingRole': ?loggingRole,
      'region': ?region,
      'securityPolicyName': ?securityPolicyName,
      'serviceManagedEgressIpAddresses': ?serviceManagedEgressIpAddresses,
      'sftpConfigs': ?switch (sftpConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetConnectorSftpConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tags': ?tags,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessRole: pulumi.decodeOptional(map['accessRole'], pulumi.decodeString),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      as2Configs: pulumi.decodeOptional(
        map['as2Configs'],
        (value) =>
            pulumi.decodeObjectList(value, GetConnectorAs2Config.fromMap),
      ),
      egressConfigs: pulumi.decodeOptional(
        map['egressConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetConnectorEgressConfig.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      loggingRole: pulumi.decodeOptional(
        map['loggingRole'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      securityPolicyName: pulumi.decodeOptional(
        map['securityPolicyName'],
        pulumi.decodeString,
      ),
      serviceManagedEgressIpAddresses: pulumi.decodeOptional(
        map['serviceManagedEgressIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sftpConfigs: pulumi.decodeOptional(
        map['sftpConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetConnectorSftpConfig.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
    );
  }
}
