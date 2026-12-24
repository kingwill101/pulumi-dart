// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getContainerDefinition.
class const GetContainerDefinitionResult({
  final String? containerName,

  /// CPU limit for this container definition
  final int? cpu,

  /// Indicator if networking is disabled
  final bool? disableNetworking,

  /// Set docker labels
  final Map<String, String>? dockerLabels,

  /// Environment in use
  final Map<String, String>? environment,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Docker image in use, including the digest
  final String? image,

  /// Digest of the docker image in use
  final String? imageDigest,

  /// Memory limit for this container definition
  final int? memory,

  /// Soft limit (in MiB) of memory to reserve for the container. When system memory is under contention, Docker attempts to keep the container memory to this soft limit
  final int? memoryReservation,
  final String? region,
  final String? taskDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': ?containerName,
      'cpu': ?cpu,
      'disableNetworking': ?disableNetworking,
      'dockerLabels': ?dockerLabels,
      'environment': ?environment,
      'id': ?id,
      'image': ?image,
      'imageDigest': ?imageDigest,
      'memory': ?memory,
      'memoryReservation': ?memoryReservation,
      'region': ?region,
      'taskDefinition': ?taskDefinition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeOptional(
        map['containerName'],
        pulumi.decodeString,
      ),
      cpu: pulumi.decodeOptional(map['cpu'], pulumi.decodeInt),
      disableNetworking: pulumi.decodeOptional(
        map['disableNetworking'],
        pulumi.decodeBool,
      ),
      dockerLabels: pulumi.decodeOptional(
        map['dockerLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      environment: pulumi.decodeOptional(
        map['environment'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      image: pulumi.decodeOptional(map['image'], pulumi.decodeString),
      imageDigest: pulumi.decodeOptional(
        map['imageDigest'],
        pulumi.decodeString,
      ),
      memory: pulumi.decodeOptional(map['memory'], pulumi.decodeInt),
      memoryReservation: pulumi.decodeOptional(
        map['memoryReservation'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      taskDefinition: pulumi.decodeOptional(
        map['taskDefinition'],
        pulumi.decodeString,
      ),
    );
  }
}
