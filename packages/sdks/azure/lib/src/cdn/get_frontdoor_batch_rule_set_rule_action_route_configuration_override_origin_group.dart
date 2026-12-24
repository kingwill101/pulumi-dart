// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFrontdoorBatchRuleSetRuleActionRouteConfigurationOverrideOriginGroup({
  /// The ID of the Front Door Origin Group associated with this action.
  required final pulumi.Input<String> cdnFrontdoorOriginGroupId,

  /// The forwarding protocol applied to this action.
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
