// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_intrusion_detection_configuration.dart';

/// Configuration for intrusion detection mode and rules.
class const FirewallPolicyIntrusionDetection({
  /// Intrusion detection configuration properties.
  final pulumi.Input<FirewallPolicyIntrusionDetectionConfiguration?>?
  configuration,

  /// Intrusion detection general state. When attached to a parent policy, the firewall's effective IDPS mode is the stricter mode of the two.
  final pulumi.Input<dynamic>? mode,

  /// IDPS profile name. When attached to a parent policy, the firewall's effective profile is the profile name of the parent policy.
  final pulumi.Input<dynamic>? profile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyIntrusionDetectionConfiguration,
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
        FirewallPolicyIntrusionDetectionConfiguration.fromMap,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], (value) => value),
      profile: pulumi.decodeOptionalInput(map['profile'], (value) => value),
    );
  }
}
