// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrontdoorBatchRuleSetRuleActionsRouteConfigurationOverrideOriginGroup({
  /// The Front Door Origin Group resource ID that the request should be routed to.
  ///
  /// &gt; **Note:** If you remove the `originGroup` block from a rule that currently points at the only enabled origin in an Origin Group, apply the Batch Rule Set update first and then remove or disable the last origin in a separate apply. The service rejects deleting or disabling the last origin while the Origin Group is still associated with a route or a rule.
  required final pulumi.Input<String> cdnFrontdoorOriginGroupId,

  /// The forwarding protocol the request is redirected as. Possible values are `MatchRequest`, `HttpOnly`, and `HttpsOnly`.
  required final pulumi.Input<String> forwardingProtocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnFrontdoorOriginGroupId': cdnFrontdoorOriginGroupId,
      'forwardingProtocol': forwardingProtocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdnFrontdoorOriginGroupId: pulumi.decodeInput(
        map['cdnFrontdoorOriginGroupId'],
        pulumi.decodeString,
      ),
      forwardingProtocol: pulumi.decodeInput(
        map['forwardingProtocol'],
        pulumi.decodeString,
      ),
    );
  }
}
