// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plugin_instance_action.dart';
import 'plugin_instance_auth_config.dart';

/// {@template pulumi_apihub_plugin_instance_plugin_instance_args_doc}
/// The set of arguments for PluginInstance.
/// {@endtemplate}
/// {@macro pulumi_apihub_plugin_instance_plugin_instance_args_doc}
class const PluginInstanceArgs({
  /// The action status for the plugin instance.
  /// Structure is documented below.
  final pulumi.Input<List<PluginInstanceAction>?>? actions,

  /// AuthConfig represents the authentication information.
  /// Structure is documented below.
  final pulumi.Input<PluginInstanceAuthConfig?>? authConfig,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The display name for this plugin instance. Max length is 255 characters.
  final pulumi.Input<bool?>? disable,

  /// The display name for this plugin instance. Max length is 255 characters.
  required final pulumi.Input<String> displayName,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> plugin,

  /// The ID to use for the plugin instance, which will become the final
  /// component of the plugin instance's resource name. This field is optional.
  /// * If provided, the same will be used. The service will throw an error if
  /// the specified id is already used by another plugin instance in the plugin
  /// resource.
  /// * If not provided, a system generated id will be used.
  /// This value should be 4-63 characters, and valid characters
  /// are /a-z[0-9]-_/.
  required final pulumi.Input<String> pluginInstanceId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Optional. The source project id of the plugin instance. This will be the id of runtime project in case of gcp based plugins and org id in case of non gcp based plugins. This field will be a required field for Google provided on-ramp plugins.
  final pulumi.Input<String?>? sourceProjectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<PluginInstanceAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  PluginInstanceAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'authConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PluginInstanceAuthConfig,
            Map<String, dynamic>
          >(authConfig, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'disable': ?disable,
      'displayName': displayName,
      'location': location,
      'plugin': plugin,
      'pluginInstanceId': pluginInstanceId,
      'project': ?project,
      'sourceProjectId': ?sourceProjectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(value, PluginInstanceAction.fromMap),
      ),
      authConfig: pulumi.decodeOptionalObjectInput(
        map['authConfig'],
        PluginInstanceAuthConfig.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      disable: pulumi.decodeOptionalInput(map['disable'], pulumi.decodeBool),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      plugin: pulumi.decodeInput(map['plugin'], pulumi.decodeString),
      pluginInstanceId: pulumi.decodeInput(
        map['pluginInstanceId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sourceProjectId: pulumi.decodeOptionalInput(
        map['sourceProjectId'],
        pulumi.decodeString,
      ),
    );
  }
}
