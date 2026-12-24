// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMicrovmsMicroVmEgressPolicyRule({
  /// An exact host such as 'api.example.com', or a wildcard such as '*.example.com'.
  final pulumi.Input<String?>? domain,

  /// An exact IP address. CIDR ranges are not supported.
  final pulumi.Input<String?>? ip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'domain': ?domain, 'ip': ?ip};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
    );
  }
}
