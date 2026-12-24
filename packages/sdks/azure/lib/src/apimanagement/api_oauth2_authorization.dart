// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApiOauth2Authorization({
  /// OAuth authorization server identifier. The name of an OAuth2 Authorization Server.
  required final pulumi.Input<String> authorizationServerName,

  /// Operations scope.
  final pulumi.Input<String?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationServerName': authorizationServerName,
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationServerName: pulumi.decodeInput(
        map['authorizationServerName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
    );
  }
}
