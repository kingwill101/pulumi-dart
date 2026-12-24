// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'keyspace_replication_specification.dart';

/// {@template pulumi_keyspaces_keyspace_keyspace_args_doc}
/// The set of arguments for Keyspace.
/// {@endtemplate}
/// {@macro pulumi_keyspaces_keyspace_keyspace_args_doc}
class const KeyspaceArgs({
  /// Name of the keyspace to be created.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Replication specification of the keyspace. See below.
  final pulumi.Input<KeyspaceReplicationSpecification?>?
  replicationSpecification,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'region': ?region,
      'replicationSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            KeyspaceReplicationSpecification,
            Map<String, dynamic>
          >(replicationSpecification, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicationSpecification: pulumi.decodeOptionalObjectInput(
        map['replicationSpecification'],
        KeyspaceReplicationSpecification.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
