// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstancePscAutoConnection({
  /// (Output)
  /// Output Only. Type of a PSC Connection.
  /// Possible values:
  /// CONNECTION_TYPE_DISCOVERY
  /// CONNECTION_TYPE_PRIMARY
  /// CONNECTION_TYPE_READER
  final pulumi.Input<String?>? connectionType,

  /// (Output)
  /// Output only. The URI of the consumer side forwarding rule.
  /// Format:
  /// projects/{project}/regions/{region}/forwardingRules/{forwarding_rule}
  final pulumi.Input<String?>? forwardingRule,

  /// (Output)
  /// Output only. The IP allocated on the consumer network for the PSC forwarding rule.
  final pulumi.Input<String?>? ipAddress,

  /// (Output, Beta)
  /// The IP version of the PSC connection. Possible values are `IPV4` and `IPV6`.
  final pulumi.Input<String?>? ipVersion,

  /// (Output)
  /// Output only. The consumer network where the IP address resides, in the form of
  /// projects/{project_id}/global/networks/{network_id}.
  final pulumi.Input<String?>? network,

  /// (Output)
  /// Output only. Ports of the exposed endpoint.
  final pulumi.Input<int?>? port,

  /// (Output)
  /// Output only. The consumer projectId where the forwarding rule is created from.
  final pulumi.Input<String?>? projectId,

  /// (Output)
  /// Output only. The PSC connection id of the forwarding rule connected to the
  /// service attachment.
  final pulumi.Input<String?>? pscConnectionId,

  /// (Output)
  /// Output Only. The status of the PSC connection: whether a connection exists and ACTIVE or it no longer exists.
  /// Possible values:
  /// ACTIVE
  /// NOT_FOUND
  final pulumi.Input<String?>? pscConnectionStatus,

  /// (Output)
  /// Output only. The service attachment which is the target of the PSC connection, in the form of projects/{project-id}/regions/{region}/serviceAttachments/{service-attachment-id}.
  final pulumi.Input<String?>? serviceAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionType': ?connectionType,
      'forwardingRule': ?forwardingRule,
      'ipAddress': ?ipAddress,
      'ipVersion': ?ipVersion,
      'network': ?network,
      'port': ?port,
      'projectId': ?projectId,
      'pscConnectionId': ?pscConnectionId,
      'pscConnectionStatus': ?pscConnectionStatus,
      'serviceAttachment': ?serviceAttachment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionType: pulumi.decodeOptionalInput(
        map['connectionType'],
        pulumi.decodeString,
      ),
      forwardingRule: pulumi.decodeOptionalInput(
        map['forwardingRule'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      ipVersion: pulumi.decodeOptionalInput(
        map['ipVersion'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      pscConnectionId: pulumi.decodeOptionalInput(
        map['pscConnectionId'],
        pulumi.decodeString,
      ),
      pscConnectionStatus: pulumi.decodeOptionalInput(
        map['pscConnectionStatus'],
        pulumi.decodeString,
      ),
      serviceAttachment: pulumi.decodeOptionalInput(
        map['serviceAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}
