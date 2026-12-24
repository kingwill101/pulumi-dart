// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_advanced_settings_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_event_handler_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_form_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_fulfillment_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_knowledge_connector_settings_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_transition_route_response.dart';

/// A Dialogflow CX conversation (session) can be described and visualized as a state machine. The states of a CX session are represented by pages. For each flow, you define many pages, where your combined pages can handle a complete conversation on the topics the flow is designed for. At any given moment, exactly one page is the current page, the current page is considered active, and the flow associated with that page is considered active. Every flow has a special start page. When a flow initially becomes active, the start page page becomes the current page. For each conversational turn, the current page will either stay the same or transition to another page. You configure each page to collect information from the end-user that is relevant for the conversational state represented by the page. For more information, see the [Page guide](https://cloud.google.com/dialogflow/cx/docs/concept/page).
class const GoogleCloudDialogflowCxV3beta1PageResponse({
  /// Hierarchical advanced settings for this page. The settings exposed at the lower level overrides the settings exposed at the higher level.
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1AdvancedSettingsResponse
  >
  advancedSettings,

  /// The human-readable name of the page, unique within the flow.
  required final pulumi.Input<String> displayName,

  /// The fulfillment to call when the session is entering the page.
  required final pulumi.Input<GoogleCloudDialogflowCxV3beta1FulfillmentResponse>
  entryFulfillment,

  /// Handlers associated with the page to handle events such as webhook errors, no match or no input.
  required final pulumi.Input<
    List<GoogleCloudDialogflowCxV3beta1EventHandlerResponse>
  >
  eventHandlers,

  /// The form associated with the page, used for collecting parameters relevant to the page.
  required final pulumi.Input<GoogleCloudDialogflowCxV3beta1FormResponse> form,

  /// Optional. Knowledge connector configuration.
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1KnowledgeConnectorSettingsResponse
  >
  knowledgeConnectorSettings,

  /// The unique identifier of the page. Required for the Pages.UpdatePage method. Pages.CreatePage populates the name automatically. Format: `projects//locations//agents//flows//pages/`.
  required final pulumi.Input<String> name,

  /// Ordered list of `TransitionRouteGroups` added to the page. Transition route groups must be unique within a page. If the page links both flow-level transition route groups and agent-level transition route groups, the flow-level ones will have higher priority and will be put before the agent-level ones. * If multiple transition routes within a page scope refer to the same intent, then the precedence order is: page's transition route -&gt; page's transition route group -&gt; flow's transition routes. * If multiple transition route groups within a page contain the same intent, then the first group in the ordered list takes precedence. Format:`projects//locations//agents//flows//transitionRouteGroups/` or `projects//locations//agents//transitionRouteGroups/` for agent-level groups.
  required final pulumi.Input<List<String>> transitionRouteGroups,

  /// A list of transitions for the transition rules of this page. They route the conversation to another page in the same flow, or another flow. When we are in a certain page, the TransitionRoutes are evalauted in the following order: * TransitionRoutes defined in the page with intent specified. * TransitionRoutes defined in the transition route groups with intent specified. * TransitionRoutes defined in flow with intent specified. * TransitionRoutes defined in the transition route groups with intent specified. * TransitionRoutes defined in the page with only condition specified. * TransitionRoutes defined in the transition route groups with only condition specified.
  required final pulumi.Input<
    List<GoogleCloudDialogflowCxV3beta1TransitionRouteResponse>
  >
  transitionRoutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedSettings':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1AdvancedSettingsResponse,
            Map<String, dynamic>
          >(advancedSettings, (value) => value.toMap()),
      'displayName': displayName,
      'entryFulfillment':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1FulfillmentResponse,
            Map<String, dynamic>
          >(entryFulfillment, (value) => value.toMap()),
      'eventHandlers':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowCxV3beta1EventHandlerResponse>,
            List<Map<String, dynamic>>
          >(
            eventHandlers,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1EventHandlerResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'form':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1FormResponse,
            Map<String, dynamic>
          >(form, (value) => value.toMap()),
      'knowledgeConnectorSettings':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1KnowledgeConnectorSettingsResponse,
            Map<String, dynamic>
          >(knowledgeConnectorSettings, (value) => value.toMap()),
      'name': name,
      'transitionRouteGroups': transitionRouteGroups,
      'transitionRoutes':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowCxV3beta1TransitionRouteResponse>,
            List<Map<String, dynamic>>
          >(
            transitionRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1TransitionRouteResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedSettings: pulumi.decodeObjectInput(
        map['advancedSettings'],
        GoogleCloudDialogflowCxV3beta1AdvancedSettingsResponse.fromMap,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      entryFulfillment: pulumi.decodeObjectInput(
        map['entryFulfillment'],
        GoogleCloudDialogflowCxV3beta1FulfillmentResponse.fromMap,
      ),
      eventHandlers: pulumi.decodeInput(
        map['eventHandlers'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1EventHandlerResponse.fromMap,
        ),
      ),
      form: pulumi.decodeObjectInput(
        map['form'],
        GoogleCloudDialogflowCxV3beta1FormResponse.fromMap,
      ),
      knowledgeConnectorSettings: pulumi.decodeObjectInput(
        map['knowledgeConnectorSettings'],
        GoogleCloudDialogflowCxV3beta1KnowledgeConnectorSettingsResponse
            .fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      transitionRouteGroups: pulumi.decodeInput(
        map['transitionRouteGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      transitionRoutes: pulumi.decodeInput(
        map['transitionRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1TransitionRouteResponse.fromMap,
        ),
      ),
    );
  }
}
