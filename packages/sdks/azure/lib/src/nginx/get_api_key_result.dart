// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getApiKey.
class const GetApiKeyResult({
  /// The RFC3339 formatted time after which this Dataplane API Key is no longer valid.
  final String? endDateTime,

  /// The first three characters of the secret text to help identify it in use.
  final String? hint,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? nginxDeploymentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endDateTime': ?endDateTime,
      'hint': ?hint,
      'id': ?id,
      'name': ?name,
      'nginxDeploymentId': ?nginxDeploymentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endDateTime: pulumi.decodeOptional(
        map['endDateTime'],
        pulumi.decodeString,
      ),
      hint: pulumi.decodeOptional(map['hint'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nginxDeploymentId: pulumi.decodeOptional(
        map['nginxDeploymentId'],
        pulumi.decodeString,
      ),
    );
  }
}
