// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'profile_scrubbing_rules_response.dart';

/// Defines rules that scrub sensitive fields in the Azure Front Door profile logs.
class const ProfileLogScrubbingResponse({
  /// List of log scrubbing rules applied to the Azure Front Door profile logs.
  final pulumi.Input<List<ProfileScrubbingRulesResponse>?>? scrubbingRules,

  /// State of the log scrubbing config. Default value is Enabled.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scrubbingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProfileScrubbingRulesResponse>,
            List<Map<String, dynamic>>
          >(
            scrubbingRules,
            (value) =>
                pulumi.Input.encodeList<
                  ProfileScrubbingRulesResponse,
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
          ProfileScrubbingRulesResponse.fromMap,
        ),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
