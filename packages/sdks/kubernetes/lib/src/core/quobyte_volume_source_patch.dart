// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a Quobyte mount that lasts the lifetime of a pod. Quobyte volumes do not support ownership management or SELinux relabeling.
class const QuobyteVolumeSourcePatch({
  /// group to map volume access to Default is no group
  final pulumi.Input<String?>? group,

  /// readOnly here will force the Quobyte volume to be mounted with read-only permissions. Defaults to false.
  final pulumi.Input<bool?>? readOnly,

  /// registry represents a single or multiple Quobyte Registry services specified as a string as host:port pair (multiple entries are separated with commas) which acts as the central registry for volumes
  final pulumi.Input<String?>? registry,

  /// tenant owning the given Quobyte volume in the Backend Used with dynamically provisioned Quobyte volumes, value is set by the plugin
  final pulumi.Input<String?>? tenant,

  /// user to map volume access to Defaults to serivceaccount user
  final pulumi.Input<String?>? user,

  /// volume is a string that references an already created Quobyte volume by name.
  final pulumi.Input<String?>? volume,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'group': ?group,
      'readOnly': ?readOnly,
      'registry': ?registry,
      'tenant': ?tenant,
      'user': ?user,
      'volume': ?volume,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      registry: pulumi.decodeOptionalInput(
        map['registry'],
        pulumi.decodeString,
      ),
      tenant: pulumi.decodeOptionalInput(map['tenant'], pulumi.decodeString),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
      volume: pulumi.decodeOptionalInput(map['volume'], pulumi.decodeString),
    );
  }
}
