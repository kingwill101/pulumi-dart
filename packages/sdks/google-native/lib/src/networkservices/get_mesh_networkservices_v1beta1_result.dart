// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getMesh.
class const GetMeshNetworkservicesV1beta1Result({
  /// The timestamp when the resource was created.
  final String? createTime,

  /// Optional. A free-text description of the resource. Max length 1024 characters.
  final String? description,

  /// Optional. If set to a valid TCP port (1-65535), instructs the SIDECAR proxy to listen on the specified port of localhost (127.0.0.1) address. The SIDECAR proxy will expect all traffic to be redirected to this port regardless of its actual ip:port destination. If unset, a port '15001' is used as the interception port. This is applicable only for sidecar proxy deployments.
  final int? interceptionPort,

  /// Optional. Set of label tags associated with the Mesh resource.
  final Map<String, String>? labels,

  /// Name of the Mesh resource. It matches pattern `projects/*/locations/global/meshes/`.
  final String? name,

  /// Server-defined URL of this resource
  final String? selfLink,

  /// The timestamp when the resource was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'interceptionPort': ?interceptionPort,
      'labels': ?labels,
      'name': ?name,
      'selfLink': ?selfLink,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      interceptionPort: pulumi.decodeOptional(
        map['interceptionPort'],
        pulumi.decodeInt,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
