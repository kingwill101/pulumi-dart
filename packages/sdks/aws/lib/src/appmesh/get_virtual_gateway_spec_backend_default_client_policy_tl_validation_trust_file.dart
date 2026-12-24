// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationTrustFile({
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
