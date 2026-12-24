// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultPolicyIncludeAuthMethod({
  /// The type of authentication method https://datatracker.ietf.org/doc/html/rfc8176#section-2.
  required final pulumi.Input<String> authMethod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'authMethod': authMethod};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMethod: pulumi.decodeInput(map['authMethod'], pulumi.decodeString),
    );
  }
}
