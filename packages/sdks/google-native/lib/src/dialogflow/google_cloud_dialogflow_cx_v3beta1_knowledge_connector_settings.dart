// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_data_store_connection.dart';
import 'google_cloud_dialogflow_cx_v3beta1_fulfillment.dart';

/// The Knowledge Connector settings for this page or flow. This includes information such as the attached Knowledge Bases, and the way to execute fulfillment.
class const GoogleCloudDialogflowCxV3beta1KnowledgeConnectorSettings({
  /// Optional. List of related data store connections.
  final pulumi.Input<List<GoogleCloudDialogflowCxV3beta1DataStoreConnection>?>?
  dataStoreConnections,

  /// Whether Knowledge Connector is enabled or not.
  final pulumi.Input<bool?>? enabled,

  /// The target flow to transition to. Format: `projects//locations//agents//flows/`.
  final pulumi.Input<String?>? targetFlow,

  /// The target page to transition to. Format: `projects//locations//agents//flows//pages/`.
  final pulumi.Input<String?>? targetPage,

  /// The fulfillment to be triggered. When the answers from the Knowledge Connector are selected by Dialogflow, you can utitlize the request scoped parameter `$request.knowledge.answers` (contains up to the 5 highest confidence answers) and `$request.knowledge.questions` (contains the corresponding questions) to construct the fulfillment.
  final pulumi.Input<GoogleCloudDialogflowCxV3beta1Fulfillment?>?
  triggerFulfillment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStoreConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDialogflowCxV3beta1DataStoreConnection>,
            List<Map<String, dynamic>>
          >(
            dataStoreConnections,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1DataStoreConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': ?enabled,
      'targetFlow': ?targetFlow,
      'targetPage': ?targetPage,
      'triggerFulfillment':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1Fulfillment,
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
          GoogleCloudDialogflowCxV3beta1DataStoreConnection.fromMap,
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
        GoogleCloudDialogflowCxV3beta1Fulfillment.fromMap,
      ),
    );
  }
}
