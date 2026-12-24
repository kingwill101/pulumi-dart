// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkteamMemberDefinitionCognitoMemberDefinition({
  /// An identifier for an application client. You must create the app client ID using Amazon Cognito.
  required final pulumi.Input<String> clientId,

  /// An identifier for a user group.
  required final pulumi.Input<String> userGroup,

  /// An identifier for a user pool. The user pool must be in the same region as the service that you are calling.
  required final pulumi.Input<String> userPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'userGroup': userGroup,
      'userPool': userPool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      userGroup: pulumi.decodeInput(map['userGroup'], pulumi.decodeString),
      userPool: pulumi.decodeInput(map['userPool'], pulumi.decodeString),
    );
  }
}
