// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentGatewayGoogleManaged({
  /// Operating Mode of Agent Gateway.
  /// Possible values are: `AGENT_TO_ANYWHERE`, `CLIENT_TO_AGENT`.
  required final pulumi.Input<String> governedAccessPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'governedAccessPath': governedAccessPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      governedAccessPath: pulumi.decodeInput(
        map['governedAccessPath'],
        pulumi.decodeString,
      ),
    );
  }
}
