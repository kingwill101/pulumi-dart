// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPlugin.
class const GetPluginResult({
  /// The alias of the Docker plugin. If the tag is omitted, `:latest` is complemented to the attribute value.
  final String? alias,

  /// If `true` the plugin is enabled
  final bool? enabled,

  /// The environment variables in the form of `KEY=VALUE`, e.g. `DEBUG=0`
  final List<String>? envs,

  /// If true, grant all permissions necessary to run the plugin
  final bool? grantAllPermissions,

  /// The ID of the plugin, which has precedence over the `alias` of both are given
  final String? id,

  /// The plugin name. If the tag is omitted, `:latest` is complemented to the attribute value.
  final String? name,

  /// The Docker Plugin Reference
  final String? pluginReference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'enabled': ?enabled,
      'envs': ?envs,
      'grantAllPermissions': ?grantAllPermissions,
      'id': ?id,
      'name': ?name,
      'pluginReference': ?pluginReference,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptional(map['alias'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      envs: pulumi.decodeOptional(
        map['envs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      grantAllPermissions: pulumi.decodeOptional(
        map['grantAllPermissions'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pluginReference: pulumi.decodeOptional(
        map['pluginReference'],
        pulumi.decodeString,
      ),
    );
  }
}
