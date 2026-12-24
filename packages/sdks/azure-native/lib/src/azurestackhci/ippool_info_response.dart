// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IP Pool info
class const IPPoolInfoResponse({
  /// Number of IP addresses available in the IP Pool
  required final pulumi.Input<String> available,

  /// Number of IP addresses allocated from the IP Pool
  required final pulumi.Input<String> used,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'available': available, 'used': used};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      available: pulumi.decodeInput(map['available'], pulumi.decodeString),
      used: pulumi.decodeInput(map['used'], pulumi.decodeString),
    );
  }
}
