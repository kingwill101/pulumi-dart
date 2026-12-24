// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSubscriptionExpirationPolicy({
  /// Specifies the "time-to-live" duration for an associated resource. The
  /// resource expires if it is not active for a period of ttl.
  /// If ttl is set to "", the associated resource never expires.
  /// A duration in seconds with up to nine fractional digits, terminated by 's'.
  /// Example - "3.5s".
  required final pulumi.Input<String> ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ttl': ttl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeString));
  }
}
