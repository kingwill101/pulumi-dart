// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicySecurityServicePolicyDataPolicyOptionNetworkAclCommonPolicyNetworkAclEntrySetFirstEntryPortRange({
  /// Beginning port number of the range.
  final pulumi.Input<int?>? from,

  /// Ending port number of the range.
  final pulumi.Input<int?>? to,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'from': ?from, 'to': ?to};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      from: pulumi.decodeOptionalInput(map['from'], pulumi.decodeInt),
      to: pulumi.decodeOptionalInput(map['to'], pulumi.decodeInt),
    );
  }
}
