// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_tool_connector_spec_action.dart';
import 'cx_tool_connector_spec_end_user_auth_config.dart';

class const CxToolConnectorSpec({
  /// Actions for the tool to use.
  /// Structure is documented below.
  required final pulumi.Input<List<CxToolConnectorSpecAction>> actions,

  /// Integration Connectors end-user authentication configuration.
  /// If configured, the end-user authentication fields will be passed in the Integration Connectors API request
  /// and override the admin, default authentication configured for the Connection.
  /// Note: The Connection must have authentication override enabled in order to specify an EUC configuration here - otherwise,
  /// the ConnectorTool creation will fail.
  /// See: https://cloud.google.com/application-integration/docs/configure-connectors-task#configure-authentication-override        properties:
  /// Structure is documented below.
  final pulumi.Input<CxToolConnectorSpecEndUserAuthConfig?>? endUserAuthConfig,

  /// The full resource name of the referenced Integration Connectors Connection.
  /// Format: projects/*/locations/*/connections/*
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<CxToolConnectorSpecAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  CxToolConnectorSpecAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'endUserAuthConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CxToolConnectorSpecEndUserAuthConfig,
            Map<String, dynamic>
          >(endUserAuthConfig, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) =>
            pulumi.decodeObjectList(value, CxToolConnectorSpecAction.fromMap),
      ),
      endUserAuthConfig: pulumi.decodeOptionalObjectInput(
        map['endUserAuthConfig'],
        CxToolConnectorSpecEndUserAuthConfig.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
