// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorV2ConnectorProviderJiraCloud({
  /// Status of the authorization between Jira Cloud and the service.
  final pulumi.Input<String?>? authStatus,

  /// URL to provide to customers for OAuth auth code flow.
  final pulumi.Input<String?>? authUrl,

  /// Cloud ID of the Jira Cloud.
  final pulumi.Input<String?>? cloudId,

  /// URL domain of the Jira Cloud instance.
  final pulumi.Input<String?>? domain,

  /// Jira Cloud project key.
  required final pulumi.Input<String> projectKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authStatus': ?authStatus,
      'authUrl': ?authUrl,
      'cloudId': ?cloudId,
      'domain': ?domain,
      'projectKey': projectKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authStatus: pulumi.decodeOptionalInput(
        map['authStatus'],
        pulumi.decodeString,
      ),
      authUrl: pulumi.decodeOptionalInput(map['authUrl'], pulumi.decodeString),
      cloudId: pulumi.decodeOptionalInput(map['cloudId'], pulumi.decodeString),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      projectKey: pulumi.decodeInput(map['projectKey'], pulumi.decodeString),
    );
  }
}
