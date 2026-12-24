// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_rule_action_response.dart';

class const FirewallRuleAction({
  /// The action to perform.
  /// Available values: "simulate", "ban", "challenge", "js*challenge", "managed*challenge".
  final pulumi.Input<String?>? mode,

  /// A custom content type and reponse to return when the threshold is exceeded. The custom response configured in this object will override the custom error for the zone. This object is optional.
  /// Notes: If you omit this object, Cloudflare will use the default HTML error page. If "mode" is "challenge", "managed*challenge", or "js*challenge", Cloudflare will use the zone challenge pages and you should not provide the "response" object.
  final pulumi.Input<FirewallRuleActionResponse?>? response,

  /// The time in seconds during which Cloudflare will perform the mitigation action. Must be an integer value greater than or equal to the period.
  /// Notes: If "mode" is "challenge", "managed*challenge", or "js*challenge", Cloudflare will use the zone's Challenge Passage time and you should not provide this value.
  final pulumi.Input<double?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'response':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallRuleActionResponse,
            Map<String, dynamic>
          >(response, (value) => value.toMap()),
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      response: pulumi.decodeOptionalObjectInput(
        map['response'],
        FirewallRuleActionResponse.fromMap,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeNumber),
    );
  }
}
