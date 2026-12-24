// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plugin_actions_config.dart';
import 'plugin_config_template.dart';
import 'plugin_documentation.dart';
import 'plugin_hosting_service.dart';

/// Input properties used for looking up and filtering Plugin resources.
class const PluginState({
  /// The configuration of actions supported by the plugin.
  /// Structure is documented below.
  final pulumi.Input<List<PluginActionsConfig>?>? actionsConfigs,

  /// ConfigTemplate represents the configuration template for a plugin.
  /// Structure is documented below.
  final pulumi.Input<PluginConfigTemplate?>? configTemplate,

  /// Timestamp indicating when the plugin was created.
  final pulumi.Input<String?>? createTime,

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
  final pulumi.Input<String?>? displayName,

  /// Documentation details.
  /// Structure is documented below.
  final pulumi.Input<PluginDocumentation?>? documentation,

  /// The information related to the service implemented by the plugin
  /// developer, used to invoke the plugin's functionality.
  /// Structure is documented below.
  final pulumi.Input<PluginHostingService?>? hostingService,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// Identifier. The name of the plugin.
  /// Format: `projects/{project}/locations/{location}/plugins/{plugin}`
  final pulumi.Input<String?>? name,

  /// The type of the plugin, indicating whether it is 'SYSTEM_OWNED' or
  /// 'USER_OWNED'.
  /// Possible values:
  /// OWNERSHIP_TYPE_UNSPECIFIED
  /// SYSTEM_OWNED
  /// USER_OWNED
  final pulumi.Input<String?>? ownershipType,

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
  final pulumi.Input<String?>? pluginId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Represents the state of the plugin.
  /// Note this field will not be set for plugins developed via plugin
  /// framework as the state will be managed at plugin instance level.
  /// Possible values:
  /// STATE_UNSPECIFIED
  /// ENABLED
  /// DISABLED
  final pulumi.Input<String?>? state,

  /// Timestamp indicating when the plugin was last updated.
  final pulumi.Input<String?>? updateTime,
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
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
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
      'location': ?location,
      'name': ?name,
      'ownershipType': ?ownershipType,
      'pluginCategory': ?pluginCategory,
      'pluginId': ?pluginId,
      'project': ?project,
      'state': ?state,
      'updateTime': ?updateTime,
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
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      documentation: pulumi.decodeOptionalObjectInput(
        map['documentation'],
        PluginDocumentation.fromMap,
      ),
      hostingService: pulumi.decodeOptionalObjectInput(
        map['hostingService'],
        PluginHostingService.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownershipType: pulumi.decodeOptionalInput(
        map['ownershipType'],
        pulumi.decodeString,
      ),
      pluginCategory: pulumi.decodeOptionalInput(
        map['pluginCategory'],
        pulumi.decodeString,
      ),
      pluginId: pulumi.decodeOptionalInput(
        map['pluginId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
