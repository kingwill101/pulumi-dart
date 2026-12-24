// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_transition_route.dart';

/// {@template pulumi_dialogflow_v3beta1_transition_route_group_dialogflow_v3beta1_args_doc}
/// The set of arguments for TransitionRouteGroup.
/// {@endtemplate}
/// {@macro pulumi_dialogflow_v3beta1_transition_route_group_dialogflow_v3beta1_args_doc}
class const TransitionRouteGroupDialogflowV3beta1Args({
  required final pulumi.Input<String> agentId,

  /// The human-readable name of the transition route group, unique within the flow. The display name can be no longer than 30 characters.
  required final pulumi.Input<String> displayName,
  required final pulumi.Input<String> flowId,

  /// The language of the following fields in `TransitionRouteGroup`: * `TransitionRouteGroup.transition_routes.trigger_fulfillment.messages` * `TransitionRouteGroup.transition_routes.trigger_fulfillment.conditional_cases` If not specified, the agent's default language is used. [Many languages](https://cloud.google.com/dialogflow/cx/docs/reference/language) are supported. Note: languages must be enabled in the agent before they can be used.
  final pulumi.Input<String?>? languageCode,
  final pulumi.Input<String?>? location,

  /// The unique identifier of the transition route group. TransitionRouteGroups.CreateTransitionRouteGroup populates the name automatically. Format: `projects//locations//agents//flows//transitionRouteGroups/` or `projects//locations//agents//transitionRouteGroups/` for agent-level groups.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Transition routes associated with the TransitionRouteGroup.
  final pulumi.Input<List<GoogleCloudDialogflowCxV3beta1TransitionRoute>?>?
  transitionRoutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': agentId,
      'displayName': displayName,
      'flowId': flowId,
      'languageCode': ?languageCode,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'transitionRoutes':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDialogflowCxV3beta1TransitionRoute>,
            List<Map<String, dynamic>>
          >(
            transitionRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1TransitionRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeInput(map['agentId'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      flowId: pulumi.decodeInput(map['flowId'], pulumi.decodeString),
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      transitionRoutes: pulumi.decodeOptionalInput(
        map['transitionRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1TransitionRoute.fromMap,
        ),
      ),
    );
  }
}
