// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConfigurationSetReputationOption({
  /// Date and time (in Unix time) when the reputation metrics were last given a fresh start.
  required final pulumi.Input<String> lastFreshStart,

  /// Whether tracking of reputation metrics is enabled.
  required final pulumi.Input<bool> reputationMetricsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastFreshStart': lastFreshStart,
      'reputationMetricsEnabled': reputationMetricsEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastFreshStart: pulumi.decodeInput(
        map['lastFreshStart'],
        pulumi.decodeString,
      ),
      reputationMetricsEnabled: pulumi.decodeInput(
        map['reputationMetricsEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
