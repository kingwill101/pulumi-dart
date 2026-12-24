// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_route_rule_action_request_mirror_policy_destination.dart';

class const HttpRouteRuleActionRequestMirrorPolicy({
  /// The destination the requests will be mirrored to.
  /// Structure is documented below.
  final pulumi.Input<HttpRouteRuleActionRequestMirrorPolicyDestination?>?
  destination,

  /// The percentage of requests to get mirrored to the desired destination.
  final pulumi.Input<double?>? mirrorPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteRuleActionRequestMirrorPolicyDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'mirrorPercent': ?mirrorPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalObjectInput(
        map['destination'],
        HttpRouteRuleActionRequestMirrorPolicyDestination.fromMap,
      ),
      mirrorPercent: pulumi.decodeOptionalInput(
        map['mirrorPercent'],
        pulumi.decodeNumber,
      ),
    );
  }
}
