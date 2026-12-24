// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultPolicyExcludeLinkedAppToken({
  /// The ID of an Access OIDC SaaS application
  required final pulumi.Input<String> appUid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'appUid': appUid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(appUid: pulumi.decodeInput(map['appUid'], pulumi.decodeString));
  }
}
