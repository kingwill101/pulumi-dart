// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_data_store_connection_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_fulfillment_response.dart';

/// The Knowledge Connector settings for this page or flow. This includes information such as the attached Knowledge Bases, and the way to execute fulfillment.
class const GoogleCloudDialogflowCxV3beta1KnowledgeConnectorSettingsResponse({
  /// Optional. List of related data store connections.
  required final pulumi.Input<
    List<GoogleCloudDialogflowCxV3beta1DataStoreConnectionResponse>
  >
  dataStoreConnections,

  /// Whether Knowledge Connector is enabled or not.
  required final pulumi.Input<bool> enabled,

  /// The target flow to transition to. Format: `projects//locations//agents//flows/`.
  required final pulumi.Input<String> targetFlow,

  /// The target page to transition to. Format: `projects//locations//agents//flows//pages/`.
  required final pulumi.Input<String> targetPage,

  /// The fulfillment to be triggered. When the answers from the Knowledge Connector are selected by Dialogflow, you can utitlize the request scoped parameter `$request.knowledge.answers` (contains up to the 5 highest confidence answers) and `$request.knowledge.questions` (contains the corresponding questions) to construct the fulfillment.
  required final pulumi.Input<GoogleCloudDialogflowCxV3beta1FulfillmentResponse>
  triggerFulfillment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStoreConnections':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowCxV3beta1DataStoreConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            dataStoreConnections,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1DataStoreConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': enabled,
      'targetFlow': targetFlow,
      'targetPage': targetPage,
      'triggerFulfillment':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1FulfillmentResponse,
            Map<String, dynamic>
          >(triggerFulfillment, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStoreConnections: pulumi.decodeInput(
        map['dataStoreConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1DataStoreConnectionResponse.fromMap,
        ),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      targetFlow: pulumi.decodeInput(map['targetFlow'], pulumi.decodeString),
      targetPage: pulumi.decodeInput(map['targetPage'], pulumi.decodeString),
      triggerFulfillment: pulumi.decodeObjectInput(
        map['triggerFulfillment'],
        GoogleCloudDialogflowCxV3beta1FulfillmentResponse.fromMap,
      ),
    );
  }
}
