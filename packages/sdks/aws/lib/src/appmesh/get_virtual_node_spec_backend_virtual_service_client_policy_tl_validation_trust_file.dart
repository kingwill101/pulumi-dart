// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlValidationTrustFile({
  /// Certificate trust chain for a certificate stored on the file system of the mesh endpoint that the proxy is running on.
  required final pulumi.Input<String> certificateChain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'certificateChain': certificateChain};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateChain: pulumi.decodeInput(
        map['certificateChain'],
        pulumi.decodeString,
      ),
    );
  }
}
