// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthzPolicyNetworkRuleFromNotSourceIpBlock({
  /// The length of the address range.
  required final pulumi.Input<int> length,

  /// The address prefix.
  required final pulumi.Input<String> prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'length': length, 'prefix': prefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      length: pulumi.decodeInput(map['length'], pulumi.decodeInt),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
    );
  }
}
