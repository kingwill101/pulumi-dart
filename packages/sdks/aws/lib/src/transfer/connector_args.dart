// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_as2_config.dart';
import 'connector_egress_config.dart';
import 'connector_sftp_config.dart';

/// {@template pulumi_transfer_connector_connector_args_doc}
/// The set of arguments for Connector.
/// {@endtemplate}
/// {@macro pulumi_transfer_connector_connector_args_doc}
class const ConnectorArgs({
  /// IAM Role which provides read and write access to the parent directory of the file location mentioned in the StartFileTransfer request.
  required final pulumi.Input<String> accessRole,

  /// Either SFTP or AS2 is configured. Parameters to configure for the connector object. See `as2Config` Block below.
  final pulumi.Input<ConnectorAs2Config?>? as2Config,

  /// Egress configuration for the connector. When set, enables routing through customer VPCs using VPC Lattice for private connectivity. See `egressConfig` Block below.
  final pulumi.Input<ConnectorEgressConfig?>? egressConfig,

  /// IAM Role which is required for allowing the connector to turn on CloudWatch logging for Amazon S3 events.
  final pulumi.Input<String?>? loggingRole,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the security policy for the connector.
  final pulumi.Input<String?>? securityPolicyName,

  /// Either SFTP or AS2 is configured. Parameters to configure for the connector object. See `sftpConfig` Block below.
  final pulumi.Input<ConnectorSftpConfig?>? sftpConfig,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// URL of the partners AS2 endpoint or SFTP endpoint. Required for AS2 connectors and service-managed SFTP connectors. Must be null when using VPC Lattice egress configuration.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessRole': accessRole,
      'as2Config':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorAs2Config,
            Map<String, dynamic>
          >(as2Config, (value) => value.toMap()),
      'egressConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorEgressConfig,
            Map<String, dynamic>
          >(egressConfig, (value) => value.toMap()),
      'loggingRole': ?loggingRole,
      'region': ?region,
      'securityPolicyName': ?securityPolicyName,
      'sftpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorSftpConfig,
            Map<String, dynamic>
          >(sftpConfig, (value) => value.toMap()),
      'tags': ?tags,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessRole: pulumi.decodeInput(map['accessRole'], pulumi.decodeString),
      as2Config: pulumi.decodeOptionalObjectInput(
        map['as2Config'],
        ConnectorAs2Config.fromMap,
      ),
      egressConfig: pulumi.decodeOptionalObjectInput(
        map['egressConfig'],
        ConnectorEgressConfig.fromMap,
      ),
      loggingRole: pulumi.decodeOptionalInput(
        map['loggingRole'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityPolicyName: pulumi.decodeOptionalInput(
        map['securityPolicyName'],
        pulumi.decodeString,
      ),
      sftpConfig: pulumi.decodeOptionalObjectInput(
        map['sftpConfig'],
        ConnectorSftpConfig.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
