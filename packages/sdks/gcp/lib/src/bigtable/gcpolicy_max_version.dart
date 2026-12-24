// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GCPolicyMaxVersion({
  /// Number of version before applying the GC policy.
  ///
  /// -----
  /// `gcRules` include 2 fields:
  required final pulumi.Input<int> number,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'number': number};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(number: pulumi.decodeInput(map['number'], pulumi.decodeInt));
  }
}
