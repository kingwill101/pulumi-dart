// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_application_firewall_scrubbing_rules_response.dart';

/// To scrub sensitive log fields
class const PolicySettingsResponseLogScrubbing({
  /// The rules that are applied to the logs for scrubbing.
  final pulumi.Input<List<WebApplicationFirewallScrubbingRulesResponse>?>?
  scrubbingRules,

  /// State of the log scrubbing config. Default value is Enabled.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scrubbingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebApplicationFirewallScrubbingRulesResponse>,
            List<Map<String, dynamic>>
          >(
            scrubbingRules,
            (value) =>
                pulumi.Input.encodeList<
                  WebApplicationFirewallScrubbingRulesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scrubbingRules: pulumi.decodeOptionalInput(
        map['scrubbingRules'],
        (value) => pulumi.decodeObjectList(
          value,
          WebApplicationFirewallScrubbingRulesResponse.fromMap,
        ),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
