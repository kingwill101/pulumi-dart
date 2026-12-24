// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessPoliciesResultIncludeCloudflareAccountMember({
  /// Identifier.
  required final pulumi.Input<String> accountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
    );
  }
}
