// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getClientConfig.
class const GetClientConfigResult({
  /// The OAuth2 access token used by the client to authenticate against the Google Cloud API.
  final String? accessToken,

  /// The default labels configured on the provider.
  final Map<String, String>? defaultLabels,
  final String? id,

  /// The ID of the project to apply any resources to.
  final String? project,

  /// The region to operate under.
  final String? region,

  /// The zone to operate under.
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'defaultLabels': ?defaultLabels,
      'id': ?id,
      'project': ?project,
      'region': ?region,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptional(
        map['accessToken'],
        pulumi.decodeString,
      ),
      defaultLabels: pulumi.decodeOptional(
        map['defaultLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
