// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstancePscAutoConnection({
  /// Output Only. Type of a PSC Connection.
  /// Possible values:
  /// CONNECTION_TYPE_DISCOVERY
  /// CONNECTION_TYPE_PRIMARY
  /// CONNECTION_TYPE_READER
  required final pulumi.Input<String> connectionType,

  /// Output only. The URI of the consumer side forwarding rule.
  /// Format:
  /// projects/{project}/regions/{region}/forwardingRules/{forwarding_rule}
  required final pulumi.Input<String> forwardingRule,

  /// Output only. The IP allocated on the consumer network for the PSC forwarding rule.
  required final pulumi.Input<String> ipAddress,

  /// The IP version of the PSC connection. Possible values are 'IPV4' and 'IPV6'.
  required final pulumi.Input<String> ipVersion,

  /// Output only. The consumer network where the IP address resides, in the form of
  /// projects/{project_id}/global/networks/{network_id}.
  required final pulumi.Input<String> network,

  /// Output only. Ports of the exposed endpoint.
  required final pulumi.Input<int> port,

  /// Output only. The consumer projectId where the forwarding rule is created from.
  required final pulumi.Input<String> projectId,

  /// Output only. The PSC connection id of the forwarding rule connected to the
  /// service attachment.
  required final pulumi.Input<String> pscConnectionId,

  /// Output Only. The status of the PSC connection: whether a connection exists and ACTIVE or it no longer exists.
  /// Possible values:
  /// ACTIVE
  /// NOT_FOUND
  required final pulumi.Input<String> pscConnectionStatus,

  /// Output only. The service attachment which is the target of the PSC connection, in the form of projects/{project-id}/regions/{region}/serviceAttachments/{service-attachment-id}.
  required final pulumi.Input<String> serviceAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionType': connectionType,
      'forwardingRule': forwardingRule,
      'ipAddress': ipAddress,
      'ipVersion': ipVersion,
      'network': network,
      'port': port,
      'projectId': projectId,
      'pscConnectionId': pscConnectionId,
      'pscConnectionStatus': pscConnectionStatus,
      'serviceAttachment': serviceAttachment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionType: pulumi.decodeInput(
        map['connectionType'],
        pulumi.decodeString,
      ),
      forwardingRule: pulumi.decodeInput(
        map['forwardingRule'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      ipVersion: pulumi.decodeInput(map['ipVersion'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      pscConnectionId: pulumi.decodeInput(
        map['pscConnectionId'],
        pulumi.decodeString,
      ),
      pscConnectionStatus: pulumi.decodeInput(
        map['pscConnectionStatus'],
        pulumi.decodeString,
      ),
      serviceAttachment: pulumi.decodeInput(
        map['serviceAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}
