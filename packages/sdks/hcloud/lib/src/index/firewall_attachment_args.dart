// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_firewall_attachment_firewall_attachment_args_doc}
/// The set of arguments for FirewallAttachment.
/// {@endtemplate}
/// {@macro pulumi_index_firewall_attachment_firewall_attachment_args_doc}
class const FirewallAttachmentArgs({
  /// ID of the firewall the resources
  /// should be attached to.
  required final pulumi.Input<int> firewallId,

  /// List of label selectors used to
  /// select resources to attach to the firewall.
  final pulumi.Input<List<String>?>? labelSelectors,

  /// List of Server IDs to attach to the
  /// firewall.
  final pulumi.Input<List<int>?>? serverIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallId': firewallId,
      'labelSelectors': ?labelSelectors,
      'serverIds': ?serverIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallId: pulumi.decodeInput(map['firewallId'], pulumi.decodeInt),
      labelSelectors: pulumi.decodeOptionalInput(
        map['labelSelectors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serverIds: pulumi.decodeOptionalInput(
        map['serverIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
