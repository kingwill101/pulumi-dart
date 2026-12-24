// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_secretmanager_v1beta1.dart';

/// {@template pulumi_secretmanager_v1beta1_secret_secretmanager_v1beta1_args_doc}
/// The set of arguments for Secret.
/// {@endtemplate}
/// {@macro pulumi_secretmanager_v1beta1_secret_secretmanager_v1beta1_args_doc}
class const SecretSecretmanagerV1beta1Args({
  /// The labels assigned to this Secret. Label keys must be between 1 and 63 characters long, have a UTF-8 encoding of maximum 128 bytes, and must conform to the following PCRE regular expression: `\p{Ll}\p{Lo}{0,62}` Label values must be between 0 and 63 characters long, have a UTF-8 encoding of maximum 128 bytes, and must conform to the following PCRE regular expression: `[\p{Ll}\p{Lo}\p{N}_-]{0,63}` No more than 64 labels can be assigned to a given resource.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? project,

  /// Immutable. The replication policy of the secret data attached to the Secret. The replication policy cannot be changed after the Secret has been created.
  required final pulumi.Input<ReplicationSecretmanagerV1beta1> replication,

  /// Required. This must be unique within the project. A secret ID is a string with a maximum length of 255 characters and can contain uppercase and lowercase letters, numerals, and the hyphen (`-`) and underscore (`_`) characters.
  required final pulumi.Input<String> secretId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labels': ?labels,
      'project': ?project,
      'replication':
          pulumi.Input.mapInputValue<
            ReplicationSecretmanagerV1beta1,
            Map<String, dynamic>
          >(replication, (value) => value.toMap()),
      'secretId': secretId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      replication: pulumi.decodeObjectInput(
        map['replication'],
        ReplicationSecretmanagerV1beta1.fromMap,
      ),
      secretId: pulumi.decodeInput(map['secretId'], pulumi.decodeString),
    );
  }
}
