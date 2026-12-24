// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getKafkaVersion.
class const GetKafkaVersionResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<String>? preferredVersions,
  final String? region,

  /// Status of the MSK Kafka version eg. `ACTIVE` or `DEPRECATED`.
  final String? status,
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'preferredVersions': ?preferredVersions,
      'region': ?region,
      'status': ?status,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      preferredVersions: pulumi.decodeOptional(
        map['preferredVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
