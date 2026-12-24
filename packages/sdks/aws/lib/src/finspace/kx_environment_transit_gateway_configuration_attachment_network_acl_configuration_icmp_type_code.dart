// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KxEnvironmentTransitGatewayConfigurationAttachmentNetworkAclConfigurationIcmpTypeCode({
  /// ICMP code. A value of `-1` means all codes for the specified ICMP type.
  required final pulumi.Input<int> code,

  /// ICMP type. A value of `-1` means all types.
  required final pulumi.Input<int> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': code, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeInt),
    );
  }
}
