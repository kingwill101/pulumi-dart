// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlValidationTrustAcm({
  /// One or more ACM ARNs.
  required final pulumi.Input<List<String>> certificateAuthorityArns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorityArns': certificateAuthorityArns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthorityArns: pulumi.decodeInput(
        map['certificateAuthorityArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
