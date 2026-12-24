// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The `MembershipRole` expiry details.
class const ExpiryDetailResponseCloudidentityV1beta1({
  /// The time at which the `MembershipRole` will expire.
  required final pulumi.Input<String> expireTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expireTime': expireTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expireTime: pulumi.decodeInput(map['expireTime'], pulumi.decodeString),
    );
  }
}
