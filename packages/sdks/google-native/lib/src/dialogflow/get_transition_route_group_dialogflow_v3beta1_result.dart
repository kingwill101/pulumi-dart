// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_transition_route_response.dart';

/// Result data returned by getTransitionRouteGroup.
class const GetTransitionRouteGroupDialogflowV3beta1Result({
  /// The human-readable name of the transition route group, unique within the flow. The display name can be no longer than 30 characters.
  final String? displayName,

  /// The unique identifier of the transition route group. TransitionRouteGroups.CreateTransitionRouteGroup populates the name automatically. Format: `projects//locations//agents//flows//transitionRouteGroups/` or `projects//locations//agents//transitionRouteGroups/` for agent-level groups.
  final String? name,

  /// Transition routes associated with the TransitionRouteGroup.
  final List<GoogleCloudDialogflowCxV3beta1TransitionRouteResponse>?
  transitionRoutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'name': ?name,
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
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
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
