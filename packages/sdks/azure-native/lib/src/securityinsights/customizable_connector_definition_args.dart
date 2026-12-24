// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customizable_connections_config.dart';
import 'customizable_connector_ui_config.dart';

/// {@template pulumi_securityinsights_customizable_connector_definition_args_doc}
/// The set of arguments for CustomizableConnectorDefinition.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_customizable_connector_definition_args_doc}
class const CustomizableConnectorDefinitionArgs({
  /// The UiConfig for 'Customizable' connector definition kind.
  final pulumi.Input<CustomizableConnectionsConfig?>? connectionsConfig,

  /// The UiConfig for 'Customizable' connector definition kind.
  required final pulumi.Input<CustomizableConnectorUiConfig> connectorUiConfig,

  /// Gets or sets the connector definition created date in UTC format.
  final pulumi.Input<String?>? createdTimeUtc,

  /// The data connector definition name.
  final pulumi.Input<String?>? dataConnectorDefinitionName,

  /// The kind of the data connector definitions
  /// Expected value is 'Customizable'.
  required final pulumi.Input<String> kind,

  /// Gets or sets the connector definition last modified date in UTC format.
  final pulumi.Input<String?>? lastModifiedUtc,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CustomizableConnectionsConfig,
            Map<String, dynamic>
          >(connectionsConfig, (value) => value.toMap()),
      'connectorUiConfig':
          pulumi.Input.mapInputValue<
            CustomizableConnectorUiConfig,
            Map<String, dynamic>
          >(connectorUiConfig, (value) => value.toMap()),
      'createdTimeUtc': ?createdTimeUtc,
      'dataConnectorDefinitionName': ?dataConnectorDefinitionName,
      'kind': kind,
      'lastModifiedUtc': ?lastModifiedUtc,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionsConfig: pulumi.decodeOptionalObjectInput(
        map['connectionsConfig'],
        CustomizableConnectionsConfig.fromMap,
      ),
      connectorUiConfig: pulumi.decodeObjectInput(
        map['connectorUiConfig'],
        CustomizableConnectorUiConfig.fromMap,
      ),
      createdTimeUtc: pulumi.decodeOptionalInput(
        map['createdTimeUtc'],
        pulumi.decodeString,
      ),
      dataConnectorDefinitionName: pulumi.decodeOptionalInput(
        map['dataConnectorDefinitionName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      lastModifiedUtc: pulumi.decodeOptionalInput(
        map['lastModifiedUtc'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
