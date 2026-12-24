// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_page_knowledge_connector_settings_data_store_connection.dart';
import 'cx_page_knowledge_connector_settings_trigger_fulfillment.dart';

class const CxPageKnowledgeConnectorSettings({
  /// Optional. List of related data store connections.
  /// Structure is documented below.
  final pulumi.Input<
    List<CxPageKnowledgeConnectorSettingsDataStoreConnection>?
  >?
  dataStoreConnections,

  /// Whether Knowledge Connector is enabled or not.
  final pulumi.Input<bool?>? enabled,

  /// The target flow to transition to. Format: projects/&lt;ProjectID&gt;/locations/&lt;LocationID&gt;/agents/&lt;AgentID&gt;/flows/&lt;FlowID&gt;.
  /// This field is part of a union field `target`: Only one of `targetPage` or `targetFlow` may be set.
  final pulumi.Input<String?>? targetFlow,

  /// The target page to transition to. Format: projects/&lt;ProjectID&gt;/locations/&lt;LocationID&gt;/agents/&lt;AgentID&gt;/flows/&lt;FlowID&gt;/pages/&lt;PageID&gt;.
  /// The page must be in the same host flow (the flow that owns this `KnowledgeConnectorSettings`).
  /// This field is part of a union field `target`: Only one of `targetPage` or `targetFlow` may be set.
  final pulumi.Input<String?>? targetPage,

  /// The fulfillment to be triggered.
  /// When the answers from the Knowledge Connector are selected by Dialogflow, you can utitlize the request scoped parameter $request.knowledge.answers (contains up to the 5 highest confidence answers) and $request.knowledge.questions (contains the corresponding questions) to construct the fulfillment.
  /// Structure is documented below.
  final pulumi.Input<CxPageKnowledgeConnectorSettingsTriggerFulfillment?>?
  triggerFulfillment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStoreConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<CxPageKnowledgeConnectorSettingsDataStoreConnection>,
            List<Map<String, dynamic>>
          >(
            dataStoreConnections,
            (value) =>
                pulumi.Input.encodeList<
                  CxPageKnowledgeConnectorSettingsDataStoreConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': ?enabled,
      'targetFlow': ?targetFlow,
      'targetPage': ?targetPage,
      'triggerFulfillment':
          ?pulumi.Input.mapOptionalInputValue<
            CxPageKnowledgeConnectorSettingsTriggerFulfillment,
            Map<String, dynamic>
          >(triggerFulfillment, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStoreConnections: pulumi.decodeOptionalInput(
        map['dataStoreConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          CxPageKnowledgeConnectorSettingsDataStoreConnection.fromMap,
        ),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      targetFlow: pulumi.decodeOptionalInput(
        map['targetFlow'],
        pulumi.decodeString,
      ),
      targetPage: pulumi.decodeOptionalInput(
        map['targetPage'],
        pulumi.decodeString,
      ),
      triggerFulfillment: pulumi.decodeOptionalObjectInput(
        map['triggerFulfillment'],
        CxPageKnowledgeConnectorSettingsTriggerFulfillment.fromMap,
      ),
    );
  }
}
