// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_intrusion_detection_configuration_response.dart';

/// Configuration for intrusion detection mode and rules.
class const FirewallPolicyIntrusionDetectionResponse({
  /// Intrusion detection configuration properties.
  final pulumi.Input<FirewallPolicyIntrusionDetectionConfigurationResponse?>?
  configuration,

  /// Intrusion detection general state. When attached to a parent policy, the firewall's effective IDPS mode is the stricter mode of the two.
  final pulumi.Input<String?>? mode,

  /// IDPS profile name. When attached to a parent policy, the firewall's effective profile is the profile name of the parent policy.
  final pulumi.Input<String?>? profile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyIntrusionDetectionConfigurationResponse,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'mode': ?mode,
      'profile': ?profile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        FirewallPolicyIntrusionDetectionConfigurationResponse.fromMap,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      profile: pulumi.decodeOptionalInput(map['profile'], pulumi.decodeString),
    );
  }
}
