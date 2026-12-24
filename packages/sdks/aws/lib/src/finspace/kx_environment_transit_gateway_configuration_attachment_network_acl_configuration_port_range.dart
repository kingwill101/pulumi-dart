// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KxEnvironmentTransitGatewayConfigurationAttachmentNetworkAclConfigurationPortRange({
  /// First port in the range.
  required final pulumi.Input<int> from,

  /// Last port in the range.
  required final pulumi.Input<int> to,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'from': from, 'to': to};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      from: pulumi.decodeInput(map['from'], pulumi.decodeInt),
      to: pulumi.decodeInput(map['to'], pulumi.decodeInt),
    );
  }
}
