// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlValidationTrustSd({
  /// Name of the secret for a virtual node's TLS Secret Discovery Service validation context trust.
  required final pulumi.Input<String> secretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secretName': secretName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretName: pulumi.decodeInput(map['secretName'], pulumi.decodeString),
    );
  }
}
