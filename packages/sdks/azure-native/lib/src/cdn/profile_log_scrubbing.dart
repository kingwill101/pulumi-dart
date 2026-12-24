// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'profile_scrubbing_rules.dart';

/// Defines rules that scrub sensitive fields in the Azure Front Door profile logs.
class const ProfileLogScrubbing({
  /// List of log scrubbing rules applied to the Azure Front Door profile logs.
  final pulumi.Input<List<ProfileScrubbingRules>?>? scrubbingRules,

  /// State of the log scrubbing config. Default value is Enabled.
  final pulumi.Input<dynamic>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scrubbingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProfileScrubbingRules>,
            List<Map<String, dynamic>>
          >(
            scrubbingRules,
            (value) =>
                pulumi.Input.encodeList<
                  ProfileScrubbingRules,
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
        (value) =>
            pulumi.decodeObjectList(value, ProfileScrubbingRules.fromMap),
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
    );
  }
}
