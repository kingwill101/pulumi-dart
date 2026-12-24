// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'outbound_connection_connection_properties.dart';
import 'outbound_connection_local_domain_info.dart';
import 'outbound_connection_remote_domain_info.dart';

/// {@template pulumi_opensearch_outbound_connection_outbound_connection_args_doc}
/// The set of arguments for OutboundConnection.
/// {@endtemplate}
/// {@macro pulumi_opensearch_outbound_connection_outbound_connection_args_doc}
class const OutboundConnectionArgs({
  /// Accepts the connection.
  final pulumi.Input<bool?>? acceptConnection,

  /// Connection alias that will be used by the customer for this connection.
  required final pulumi.Input<String> connectionAlias,

  /// Connection mode. Accepted values are `DIRECT` or `VPC_ENDPOINT`.
  final pulumi.Input<String?>? connectionMode,

  /// Configuration block for the outbound connection.
  final pulumi.Input<OutboundConnectionConnectionProperties?>?
  connectionProperties,

  /// Configuration block for the local Opensearch domain.
  required final pulumi.Input<OutboundConnectionLocalDomainInfo>
  localDomainInfo,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for the remote Opensearch domain.
  required final pulumi.Input<OutboundConnectionRemoteDomainInfo>
  remoteDomainInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptConnection': ?acceptConnection,
      'connectionAlias': connectionAlias,
      'connectionMode': ?connectionMode,
      'connectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            OutboundConnectionConnectionProperties,
            Map<String, dynamic>
          >(connectionProperties, (value) => value.toMap()),
      'localDomainInfo':
          pulumi.Input.mapInputValue<
            OutboundConnectionLocalDomainInfo,
            Map<String, dynamic>
          >(localDomainInfo, (value) => value.toMap()),
      'region': ?region,
      'remoteDomainInfo':
          pulumi.Input.mapInputValue<
            OutboundConnectionRemoteDomainInfo,
            Map<String, dynamic>
          >(remoteDomainInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptConnection: pulumi.decodeOptionalInput(
        map['acceptConnection'],
        pulumi.decodeBool,
      ),
      connectionAlias: pulumi.decodeInput(
        map['connectionAlias'],
        pulumi.decodeString,
      ),
      connectionMode: pulumi.decodeOptionalInput(
        map['connectionMode'],
        pulumi.decodeString,
      ),
      connectionProperties: pulumi.decodeOptionalObjectInput(
        map['connectionProperties'],
        OutboundConnectionConnectionProperties.fromMap,
      ),
      localDomainInfo: pulumi.decodeObjectInput(
        map['localDomainInfo'],
        OutboundConnectionLocalDomainInfo.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      remoteDomainInfo: pulumi.decodeObjectInput(
        map['remoteDomainInfo'],
        OutboundConnectionRemoteDomainInfo.fromMap,
      ),
    );
  }
}
