// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpcIpamPoolCidrCidrAuthorizationContext({
  /// Plain-text authorization message for the prefix and account.
  final pulumi.Input<String?>? message,

  /// Signed authorization message for the prefix and account.
  final pulumi.Input<String?>? signature,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'message': ?message, 'signature': ?signature};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      signature: pulumi.decodeOptionalInput(
        map['signature'],
        pulumi.decodeString,
      ),
    );
  }
}
