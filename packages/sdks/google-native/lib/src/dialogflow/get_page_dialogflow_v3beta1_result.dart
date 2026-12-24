// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_advanced_settings_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_event_handler_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_form_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_fulfillment_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_knowledge_connector_settings_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_transition_route_response.dart';

/// Result data returned by getPage.
class const GetPageDialogflowV3beta1Result({
  /// Hierarchical advanced settings for this page. The settings exposed at the lower level overrides the settings exposed at the higher level.
  final GoogleCloudDialogflowCxV3beta1AdvancedSettingsResponse?
  advancedSettings,

  /// The human-readable name of the page, unique within the flow.
  final String? displayName,

  /// The fulfillment to call when the session is entering the page.
  final GoogleCloudDialogflowCxV3beta1FulfillmentResponse? entryFulfillment,

  /// Handlers associated with the page to handle events such as webhook errors, no match or no input.
  final List<GoogleCloudDialogflowCxV3beta1EventHandlerResponse>? eventHandlers,

  /// The form associated with the page, used for collecting parameters relevant to the page.
  final GoogleCloudDialogflowCxV3beta1FormResponse? form,

  /// Optional. Knowledge connector configuration.
  final GoogleCloudDialogflowCxV3beta1KnowledgeConnectorSettingsResponse?
  knowledgeConnectorSettings,

  /// The unique identifier of the page. Required for the Pages.UpdatePage method. Pages.CreatePage populates the name automatically. Format: `projects//locations//agents//flows//pages/`.
  final String? name,

  /// Ordered list of `TransitionRouteGroups` added to the page. Transition route groups must be unique within a page. If the page links both flow-level transition route groups and agent-level transition route groups, the flow-level ones will have higher priority and will be put before the agent-level ones. * If multiple transition routes within a page scope refer to the same intent, then the precedence order is: page's transition route -&gt; page's transition route group -&gt; flow's transition routes. * If multiple transition route groups within a page contain the same intent, then the first group in the ordered list takes precedence. Format:`projects//locations//agents//flows//transitionRouteGroups/` or `projects//locations//agents//transitionRouteGroups/` for agent-level groups.
  final List<String>? transitionRouteGroups,

  /// A list of transitions for the transition rules of this page. They route the conversation to another page in the same flow, or another flow. When we are in a certain page, the TransitionRoutes are evalauted in the following order: * TransitionRoutes defined in the page with intent specified. * TransitionRoutes defined in the transition route groups with intent specified. * TransitionRoutes defined in flow with intent specified. * TransitionRoutes defined in the transition route groups with intent specified. * TransitionRoutes defined in the page with only condition specified. * TransitionRoutes defined in the transition route groups with only condition specified.
  final List<GoogleCloudDialogflowCxV3beta1TransitionRouteResponse>?
  transitionRoutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedSettings': ?advancedSettings?.toMap(),
      'displayName': ?displayName,
      'entryFulfillment': ?entryFulfillment?.toMap(),
      'eventHandlers': ?switch (eventHandlers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDialogflowCxV3beta1EventHandlerResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'form': ?form?.toMap(),
      'knowledgeConnectorSettings': ?knowledgeConnectorSettings?.toMap(),
      'name': ?name,
      'transitionRouteGroups': ?transitionRouteGroups,
      'transitionRoutes': ?switch (transitionRoutes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDialogflowCxV3beta1TransitionRouteResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedSettings: pulumi.decodeNullableObject(
        map['advancedSettings'],
        GoogleCloudDialogflowCxV3beta1AdvancedSettingsResponse.fromMap,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      entryFulfillment: pulumi.decodeNullableObject(
        map['entryFulfillment'],
        GoogleCloudDialogflowCxV3beta1FulfillmentResponse.fromMap,
      ),
      eventHandlers: pulumi.decodeOptional(
        map['eventHandlers'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1EventHandlerResponse.fromMap,
        ),
      ),
      form: pulumi.decodeNullableObject(
        map['form'],
        GoogleCloudDialogflowCxV3beta1FormResponse.fromMap,
      ),
      knowledgeConnectorSettings: pulumi.decodeNullableObject(
        map['knowledgeConnectorSettings'],
        GoogleCloudDialogflowCxV3beta1KnowledgeConnectorSettingsResponse
            .fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      transitionRouteGroups: pulumi.decodeOptional(
        map['transitionRouteGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      transitionRoutes: pulumi.decodeOptional(
        map['transitionRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1TransitionRouteResponse.fromMap,
        ),
      ),
    );
  }
}
