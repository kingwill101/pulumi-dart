// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServicePrincipalSamlSingleSignOn({
  /// The relative URI the service provider would redirect to after completion of the single sign-on flow.
  required final pulumi.Input<String> relayState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'relayState': relayState};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      relayState: pulumi.decodeInput(map['relayState'], pulumi.decodeString),
    );
  }
}
