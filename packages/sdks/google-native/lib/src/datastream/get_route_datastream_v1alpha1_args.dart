// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datastream_v1alpha1_get_route_datastream_v1alpha1_args_doc}
/// Arguments for getRoute.
/// {@endtemplate}
/// {@macro pulumi_datastream_v1alpha1_get_route_datastream_v1alpha1_args_doc}
class const GetRouteDatastreamV1alpha1Args({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> privateConnectionId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> routeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'privateConnectionId': privateConnectionId,
      'project': ?project,
      'routeId': routeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      privateConnectionId: pulumi.decodeInput(
        map['privateConnectionId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      routeId: pulumi.decodeInput(map['routeId'], pulumi.decodeString),
    );
  }
}
