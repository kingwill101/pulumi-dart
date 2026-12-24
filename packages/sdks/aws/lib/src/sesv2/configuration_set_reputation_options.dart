// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationSetReputationOptions({
  /// Date and time (in Unix time) when the reputation metrics were last given a fresh start. When your account is given a fresh start, your reputation metrics are calculated starting from the date of the fresh start.
  final pulumi.Input<String?>? lastFreshStart,

  /// If `true`, tracking of reputation metrics is enabled for the configuration set. If `false`, tracking of reputation metrics is disabled for the configuration set.
  final pulumi.Input<bool?>? reputationMetricsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastFreshStart': ?lastFreshStart,
      'reputationMetricsEnabled': ?reputationMetricsEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastFreshStart: pulumi.decodeOptionalInput(
        map['lastFreshStart'],
        pulumi.decodeString,
      ),
      reputationMetricsEnabled: pulumi.decodeOptionalInput(
        map['reputationMetricsEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
