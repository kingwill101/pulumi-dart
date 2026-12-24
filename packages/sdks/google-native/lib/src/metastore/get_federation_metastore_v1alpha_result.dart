// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFederation.
class const GetFederationMetastoreV1alphaResult({
  /// A map from BackendMetastore rank to BackendMetastores from which the federation service serves metadata at query time. The map key represents the order in which BackendMetastores should be evaluated to resolve database names at query time and should be greater than or equal to zero. A BackendMetastore with a lower number will be evaluated before a BackendMetastore with a higher number.
  final Map<String, String>? backendMetastores,

  /// The time when the metastore federation was created.
  final String? createTime,

  /// The federation endpoint.
  final String? endpointUri,

  /// User-defined labels for the metastore federation.
  final Map<String, String>? labels,

  /// Immutable. The relative resource name of the federation, of the form: projects/{project_number}/locations/{location_id}/federations/{federation_id}`.
  final String? name,

  /// The current state of the federation.
  final String? state,

  /// Additional information about the current state of the metastore federation, if available.
  final String? stateMessage,

  /// The globally unique resource identifier of the metastore federation.
  final String? uid,

  /// The time when the metastore federation was last updated.
  final String? updateTime,

  /// Immutable. The Apache Hive metastore version of the federation. All backend metastore versions must be compatible with the federation version.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendMetastores': ?backendMetastores,
      'createTime': ?createTime,
      'endpointUri': ?endpointUri,
      'labels': ?labels,
      'name': ?name,
      'state': ?state,
      'stateMessage': ?stateMessage,
      'uid': ?uid,
      'updateTime': ?updateTime,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendMetastores: pulumi.decodeOptional(
        map['backendMetastores'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      endpointUri: pulumi.decodeOptional(
        map['endpointUri'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateMessage: pulumi.decodeOptional(
        map['stateMessage'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
