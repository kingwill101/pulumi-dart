// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultPolicyRequireServiceToken({
  /// The ID of a Service Token.
  required final pulumi.Input<String> tokenId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tokenId': tokenId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tokenId: pulumi.decodeInput(map['tokenId'], pulumi.decodeString),
    );
  }
}
