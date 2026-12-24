// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IngressPointNetworkConfigurationPublicNetworkConfiguration({
  /// IP address type for the public ingress point. Valid values are `IPV4` and `DUAL_STACK`.
  required final pulumi.Input<String> ipType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipType': ipType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(ipType: pulumi.decodeInput(map['ipType'], pulumi.decodeString));
  }
}
