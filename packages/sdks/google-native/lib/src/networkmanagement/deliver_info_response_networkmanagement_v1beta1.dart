// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the final state "deliver" and associated resource.
class const DeliverInfoResponseNetworkmanagementV1beta1({
  /// URI of the resource that the packet is delivered to.
  required final pulumi.Input<String> resourceUri,

  /// Target type where the packet is delivered to.
  required final pulumi.Input<String> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceUri': resourceUri, 'target': target};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
    );
  }
}
