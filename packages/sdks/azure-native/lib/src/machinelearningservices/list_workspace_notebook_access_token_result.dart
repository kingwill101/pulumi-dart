// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listWorkspaceNotebookAccessToken.
class const ListWorkspaceNotebookAccessTokenResult({
  final String? accessToken,
  final int? expiresIn,
  final String? hostName,
  final String? notebookResourceId,
  final String? publicDns,
  final String? refreshToken,
  final String? scope,
  final String? tokenType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'expiresIn': ?expiresIn,
      'hostName': ?hostName,
      'notebookResourceId': ?notebookResourceId,
      'publicDns': ?publicDns,
      'refreshToken': ?refreshToken,
      'scope': ?scope,
      'tokenType': ?tokenType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptional(
        map['accessToken'],
        pulumi.decodeString,
      ),
      expiresIn: pulumi.decodeOptional(map['expiresIn'], pulumi.decodeInt),
      hostName: pulumi.decodeOptional(map['hostName'], pulumi.decodeString),
      notebookResourceId: pulumi.decodeOptional(
        map['notebookResourceId'],
        pulumi.decodeString,
      ),
      publicDns: pulumi.decodeOptional(map['publicDns'], pulumi.decodeString),
      refreshToken: pulumi.decodeOptional(
        map['refreshToken'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      tokenType: pulumi.decodeOptional(map['tokenType'], pulumi.decodeString),
    );
  }
}
