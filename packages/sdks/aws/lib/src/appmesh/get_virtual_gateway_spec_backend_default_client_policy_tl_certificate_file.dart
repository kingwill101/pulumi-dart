// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualGatewaySpecBackendDefaultClientPolicyTlCertificateFile({
  required final pulumi.Input<String> certificateChain,
  required final pulumi.Input<String> privateKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateChain': certificateChain,
      'privateKey': privateKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateChain: pulumi.decodeInput(
        map['certificateChain'],
        pulumi.decodeString,
      ),
      privateKey: pulumi.decodeInput(map['privateKey'], pulumi.decodeString),
    );
  }
}
