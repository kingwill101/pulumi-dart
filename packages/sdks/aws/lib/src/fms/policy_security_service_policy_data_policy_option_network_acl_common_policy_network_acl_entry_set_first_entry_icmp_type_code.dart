// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicySecurityServicePolicyDataPolicyOptionNetworkAclCommonPolicyNetworkAclEntrySetFirstEntryIcmpTypeCode({
  /// ICMP code.
  final pulumi.Input<int?>? code,

  /// ICMP type.
  final pulumi.Input<int?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': ?code, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeInt),
    );
  }
}
