// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_browser_enterprise_policy_location.dart';

class const AgentcoreBrowserEnterprisePolicy({
  /// Location of the enterprise policy file. See `location` below.
  required final pulumi.Input<AgentcoreBrowserEnterprisePolicyLocation>
  location,

  /// Type of browser enterprise policy. Valid values: `MANAGED`, `RECOMMENDED`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location':
          pulumi.Input.mapInputValue<
            AgentcoreBrowserEnterprisePolicyLocation,
            Map<String, dynamic>
          >(location, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeObjectInput(
        map['location'],
        AgentcoreBrowserEnterprisePolicyLocation.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
