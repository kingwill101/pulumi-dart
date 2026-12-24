// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the final state "drop" and associated resource.
class const DropInfoResponseNetworkmanagementV1beta1({
  /// Cause that the packet is dropped.
  required final pulumi.Input<String> cause,

  /// URI of the resource that caused the drop.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cause': cause, 'resourceUri': resourceUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cause: pulumi.decodeInput(map['cause'], pulumi.decodeString),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
