// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plugin_actions_config.dart';
import 'plugin_config_template.dart';
import 'plugin_documentation.dart';
import 'plugin_hosting_service.dart';

/// {@template pulumi_apihub_plugin_plugin_args_doc}
/// The set of arguments for Plugin.
/// {@endtemplate}
/// {@macro pulumi_apihub_plugin_plugin_args_doc}
class const PluginArgs({
  /// The configuration of actions supported by the plugin.
  /// Structure is documented below.
  final pulumi.Input<List<PluginActionsConfig>?>? actionsConfigs,

  /// ConfigTemplate represents the configuration template for a plugin.
  /// Structure is documented below.
  final pulumi.Input<PluginConfigTemplate?>? configTemplate,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The plugin description. Max length is 2000 characters (Unicode code
  /// points).
  final pulumi.Input<String?>? description,

  /// The display name of the plugin. Max length is 50 characters (Unicode code
  /// points).
  required final pulumi.Input<String> displayName,

  /// Documentation details.
  /// Structure is documented below.
  final pulumi.Input<PluginDocumentation?>? documentation,

  /// The information related to the service implemented by the plugin
  /// developer, used to invoke the plugin's functionality.
  /// Structure is documented below.
  final pulumi.Input<PluginHostingService?>? hostingService,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// Possible values:
  /// PLUGIN_CATEGORY_UNSPECIFIED
  /// API_GATEWAY
  /// API_PRODUCER
  final pulumi.Input<String?>? pluginCategory,

  /// The ID to use for the Plugin resource, which will become the final
  /// component of the Plugin's resource name. This field is optional.
  /// * If provided, the same will be used. The service will throw an error if
  /// the specified id is already used by another Plugin resource in the API hub
  /// instance.
  /// * If not provided, a system generated id will be used.
  /// This value should be 4-63 characters, overall resource name which will be
  /// of format
  /// `projects/{project}/locations/{location}/plugins/{plugin}`,
  /// its length is limited to 1000 characters and valid characters are
  /// /a-z[0-9]-_/.
  required final pulumi.Input<String> pluginId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionsConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PluginActionsConfig>,
            List<Map<String, dynamic>>
          >(
            actionsConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PluginActionsConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            PluginConfigTemplate,
            Map<String, dynamic>
          >(configTemplate, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': displayName,
      'documentation':
          ?pulumi.Input.mapOptionalInputValue<
            PluginDocumentation,
            Map<String, dynamic>
          >(documentation, (value) => value.toMap()),
      'hostingService':
          ?pulumi.Input.mapOptionalInputValue<
            PluginHostingService,
            Map<String, dynamic>
          >(hostingService, (value) => value.toMap()),
      'location': location,
      'pluginCategory': ?pluginCategory,
      'pluginId': pluginId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionsConfigs: pulumi.decodeOptionalInput(
        map['actionsConfigs'],
        (value) => pulumi.decodeObjectList(value, PluginActionsConfig.fromMap),
      ),
      configTemplate: pulumi.decodeOptionalObjectInput(
        map['configTemplate'],
        PluginConfigTemplate.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      documentation: pulumi.decodeOptionalObjectInput(
        map['documentation'],
        PluginDocumentation.fromMap,
      ),
      hostingService: pulumi.decodeOptionalObjectInput(
        map['hostingService'],
        PluginHostingService.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      pluginCategory: pulumi.decodeOptionalInput(
        map['pluginCategory'],
        pulumi.decodeString,
      ),
      pluginId: pulumi.decodeInput(map['pluginId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
