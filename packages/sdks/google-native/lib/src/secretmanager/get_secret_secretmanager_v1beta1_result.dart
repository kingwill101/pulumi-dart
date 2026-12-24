// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_response_secretmanager_v1beta1.dart';

/// Result data returned by getSecret.
class const GetSecretSecretmanagerV1beta1Result({
  /// The time at which the Secret was created.
  final String? createTime,

  /// The labels assigned to this Secret. Label keys must be between 1 and 63 characters long, have a UTF-8 encoding of maximum 128 bytes, and must conform to the following PCRE regular expression: `\p{Ll}\p{Lo}{0,62}` Label values must be between 0 and 63 characters long, have a UTF-8 encoding of maximum 128 bytes, and must conform to the following PCRE regular expression: `[\p{Ll}\p{Lo}\p{N}_-]{0,63}` No more than 64 labels can be assigned to a given resource.
  final Map<String, String>? labels,

  /// The resource name of the Secret in the format `projects/*/secrets/*`.
  final String? name,

  /// Immutable. The replication policy of the secret data attached to the Secret. The replication policy cannot be changed after the Secret has been created.
  final ReplicationResponseSecretmanagerV1beta1? replication,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'labels': ?labels,
      'name': ?name,
      'replication': ?replication?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      replication: pulumi.decodeNullableObject(
        map['replication'],
        ReplicationResponseSecretmanagerV1beta1.fromMap,
      ),
    );
  }
}
