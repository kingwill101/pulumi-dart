// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyBasedRouteInterconnectAttachment({
  /// Cloud region to install this policy-based route on for Interconnect attachments. Use `all` to install it on all Interconnect attachments.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(region: pulumi.decodeInput(map['region'], pulumi.decodeString));
  }
}
