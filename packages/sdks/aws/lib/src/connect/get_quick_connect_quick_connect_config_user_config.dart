// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetQuickConnectQuickConnectConfigUserConfig({
  /// Identifier of the contact flow.
  required final pulumi.Input<String> contactFlowId,

  /// Identifier for the user.
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'contactFlowId': contactFlowId, 'userId': userId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactFlowId: pulumi.decodeInput(
        map['contactFlowId'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
