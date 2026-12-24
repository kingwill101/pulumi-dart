// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FirewallAttachment resources.
class const FirewallAttachmentState({
  /// ID of the firewall the resources
  /// should be attached to.
  final pulumi.Input<int?>? firewallId,

  /// List of label selectors used to
  /// select resources to attach to the firewall.
  final pulumi.Input<List<String>?>? labelSelectors,

  /// List of Server IDs to attach to the
  /// firewall.
  final pulumi.Input<List<int>?>? serverIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallId': ?firewallId,
      'labelSelectors': ?labelSelectors,
      'serverIds': ?serverIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallId: pulumi.decodeOptionalInput(
        map['firewallId'],
        pulumi.decodeInt,
      ),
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
