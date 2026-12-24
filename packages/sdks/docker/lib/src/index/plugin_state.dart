// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plugin_grant_permission.dart';

/// Input properties used for looking up and filtering Plugin resources.
class const PluginState({
  /// Docker Plugin alias
  final pulumi.Input<String?>? alias,

  /// HTTP client timeout to enable the plugin
  final pulumi.Input<int?>? enableTimeout,

  /// If `true` the plugin is enabled. Defaults to `true`
  final pulumi.Input<bool?>? enabled,

  /// The environment variables in the form of `KEY=VALUE`, e.g. `DEBUG=0`
  final pulumi.Input<List<String>?>? envs,

  /// If true, then the plugin is destroyed forcibly
  final pulumi.Input<bool?>? forceDestroy,

  /// If true, then the plugin is disabled forcibly
  final pulumi.Input<bool?>? forceDisable,

  /// If true, grant all permissions necessary to run the plugin
  final pulumi.Input<bool?>? grantAllPermissions,

  /// Grant specific permissions only
  final pulumi.Input<List<PluginGrantPermission>?>? grantPermissions,

  /// Docker Plugin name
  final pulumi.Input<String?>? name,

  /// Docker Plugin Reference
  final pulumi.Input<String?>? pluginReference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'enableTimeout': ?enableTimeout,
      'enabled': ?enabled,
      'envs': ?envs,
      'forceDestroy': ?forceDestroy,
      'forceDisable': ?forceDisable,
      'grantAllPermissions': ?grantAllPermissions,
      'grantPermissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<PluginGrantPermission>,
            List<Map<String, dynamic>>
          >(
            grantPermissions,
            (value) =>
                pulumi.Input.encodeList<
                  PluginGrantPermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'pluginReference': ?pluginReference,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
      enableTimeout: pulumi.decodeOptionalInput(
        map['enableTimeout'],
        pulumi.decodeInt,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      envs: pulumi.decodeOptionalInput(
        map['envs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      forceDisable: pulumi.decodeOptionalInput(
        map['forceDisable'],
        pulumi.decodeBool,
      ),
      grantAllPermissions: pulumi.decodeOptionalInput(
        map['grantAllPermissions'],
        pulumi.decodeBool,
      ),
      grantPermissions: pulumi.decodeOptionalInput(
        map['grantPermissions'],
        (value) =>
            pulumi.decodeObjectList(value, PluginGrantPermission.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pluginReference: pulumi.decodeOptionalInput(
        map['pluginReference'],
        pulumi.decodeString,
      ),
    );
  }
}
