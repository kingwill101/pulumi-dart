// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_list_connection_keys_args_doc}
/// Arguments for listConnectionKeys.
/// {@endtemplate}
/// {@macro pulumi_web_list_connection_keys_args_doc}
class const ListConnectionKeysArgs({
  /// The connection name.
  required final pulumi.Input<String> connectionName,

  /// Resource Id
  final pulumi.Input<String?>? id,

  /// Kind of resource
  final pulumi.Input<String?>? kind,

  /// Resource Location
  final pulumi.Input<String?>? location,

  /// Resource Name
  final pulumi.Input<String?>? name,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,

  /// Resource type
  final pulumi.Input<String?>? type,

  /// time span for how long the keys will be valid
  final pulumi.Input<String?>? validityTimeSpan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': connectionName,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'type': ?type,
      'validityTimeSpan': ?validityTimeSpan,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      validityTimeSpan: pulumi.decodeOptionalInput(
        map['validityTimeSpan'],
        pulumi.decodeString,
      ),
    );
  }
}
