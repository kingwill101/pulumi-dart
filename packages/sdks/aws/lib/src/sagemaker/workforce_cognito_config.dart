// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkforceCognitoConfig({
  /// The client ID for your Amazon Cognito user pool.
  required final pulumi.Input<String> clientId,

  /// ID for your Amazon Cognito user pool.
  required final pulumi.Input<String> userPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clientId': clientId, 'userPool': userPool};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      userPool: pulumi.decodeInput(map['userPool'], pulumi.decodeString),
    );
  }
}
