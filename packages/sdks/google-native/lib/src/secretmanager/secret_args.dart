// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication.dart';
import 'rotation.dart';
import 'topic.dart';

/// {@template pulumi_secretmanager_v1_secret_args_doc}
/// The set of arguments for Secret.
/// {@endtemplate}
/// {@macro pulumi_secretmanager_v1_secret_args_doc}
class const SecretArgs({
  /// Optional. Custom metadata about the secret. Annotations are distinct from various forms of labels. Annotations exist to allow client tools to store their own state information without requiring a database. Annotation keys must be between 1 and 63 characters long, have a UTF-8 encoding of maximum 128 bytes, begin and end with an alphanumeric character ([a-z0-9A-Z]), and may have dashes (-), underscores (_), dots (.), and alphanumerics in between these symbols. The total size of annotation keys and values must be less than 16KiB.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Optional. Etag of the currently stored Secret.
  final pulumi.Input<String?>? etag,

  /// Optional. Timestamp in UTC when the Secret is scheduled to expire. This is always provided on output, regardless of what was sent on input.
  final pulumi.Input<String?>? expireTime,

  /// The labels assigned to this Secret. Label keys must be between 1 and 63 characters long, have a UTF-8 encoding of maximum 128 bytes, and must conform to the following PCRE regular expression: `\p{Ll}\p{Lo}{0,62}` Label values must be between 0 and 63 characters long, have a UTF-8 encoding of maximum 128 bytes, and must conform to the following PCRE regular expression: `[\p{Ll}\p{Lo}\p{N}_-]{0,63}` No more than 64 labels can be assigned to a given resource.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? project,

  /// Immutable. The replication policy of the secret data attached to the Secret. The replication policy cannot be changed after the Secret has been created.
  required final pulumi.Input<Replication> replication,

  /// Optional. Rotation policy attached to the Secret. May be excluded if there is no rotation policy.
  final pulumi.Input<Rotation?>? rotation,

  /// Required. This must be unique within the project. A secret ID is a string with a maximum length of 255 characters and can contain uppercase and lowercase letters, numerals, and the hyphen (`-`) and underscore (`_`) characters.
  required final pulumi.Input<String> secretId,

  /// Optional. A list of up to 10 Pub/Sub topics to which messages are published when control plane operations are called on the secret or its versions.
  final pulumi.Input<List<Topic>?>? topics,

  /// Input only. The TTL for the Secret.
  final pulumi.Input<String?>? ttl,

  /// Optional. Mapping from version alias to version name. A version alias is a string with a maximum length of 63 characters and can contain uppercase and lowercase letters, numerals, and the hyphen (`-`) and underscore ('_') characters. An alias string must start with a letter and cannot be the string 'latest' or 'NEW'. No more than 50 aliases can be assigned to a given secret. Version-Alias pairs will be viewable via GetSecret and modifiable via UpdateSecret. At launch Access by Allias will only be supported on GetSecretVersion and AccessSecretVersion.
  final pulumi.Input<Map<String, String>?>? versionAliases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'etag': ?etag,
      'expireTime': ?expireTime,
      'labels': ?labels,
      'project': ?project,
      'replication':
          pulumi.Input.mapInputValue<Replication, Map<String, dynamic>>(
            replication,
            (value) => value.toMap(),
          ),
      'rotation':
          ?pulumi.Input.mapOptionalInputValue<Rotation, Map<String, dynamic>>(
            rotation,
            (value) => value.toMap(),
          ),
      'secretId': secretId,
      'topics':
          ?pulumi.Input.mapOptionalInputValue<
            List<Topic>,
            List<Map<String, dynamic>>
          >(
            topics,
            (value) => pulumi.Input.encodeList<Topic, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'ttl': ?ttl,
      'versionAliases': ?versionAliases,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      expireTime: pulumi.decodeOptionalInput(
        map['expireTime'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      replication: pulumi.decodeObjectInput(
        map['replication'],
        Replication.fromMap,
      ),
      rotation: pulumi.decodeOptionalObjectInput(
        map['rotation'],
        Rotation.fromMap,
      ),
      secretId: pulumi.decodeInput(map['secretId'], pulumi.decodeString),
      topics: pulumi.decodeOptionalInput(
        map['topics'],
        (value) => pulumi.decodeObjectList(value, Topic.fromMap),
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeString),
      versionAliases: pulumi.decodeOptionalInput(
        map['versionAliases'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
