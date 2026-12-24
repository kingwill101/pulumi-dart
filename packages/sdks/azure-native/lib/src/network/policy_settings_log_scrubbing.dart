// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_application_firewall_scrubbing_rules.dart';

/// To scrub sensitive log fields
class const PolicySettingsLogScrubbing({
  /// The rules that are applied to the logs for scrubbing.
  final pulumi.Input<List<WebApplicationFirewallScrubbingRules>?>?
  scrubbingRules,

  /// State of the log scrubbing config. Default value is Enabled.
  final pulumi.Input<dynamic>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scrubbingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebApplicationFirewallScrubbingRules>,
            List<Map<String, dynamic>>
          >(
            scrubbingRules,
            (value) =>
                pulumi.Input.encodeList<
                  WebApplicationFirewallScrubbingRules,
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
          WebApplicationFirewallScrubbingRules.fromMap,
        ),
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
    );
  }
}
