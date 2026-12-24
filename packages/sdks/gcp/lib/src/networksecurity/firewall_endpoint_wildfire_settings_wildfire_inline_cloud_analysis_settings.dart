// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallEndpointWildfireSettingsWildfireInlineCloudAnalysisSettings({
  /// The maximum duration for which the firewall endpoint holds a file
  /// while waiting for an inline cloud analysis verdict before taking
  /// the configured timeout action (1ms to 240000ms, default 30000ms).
  /// A duration in seconds with up to nine fractional digits, ending with 's'.
  /// Example: "30s".
  final pulumi.Input<String?>? maxAnalysisDuration,

  /// Indicates whether logging is disabled when a WildFire inline cloud
  /// analysis submission times out.
  final pulumi.Input<bool?>? submissionTimeoutLoggingDisabled,

  /// The action to take when WildFire inline cloud analysis times out.
  /// Possible values are: `ALLOW`, `DENY`.
  final pulumi.Input<String?>? timeoutAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxAnalysisDuration': ?maxAnalysisDuration,
      'submissionTimeoutLoggingDisabled': ?submissionTimeoutLoggingDisabled,
      'timeoutAction': ?timeoutAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxAnalysisDuration: pulumi.decodeOptionalInput(
        map['maxAnalysisDuration'],
        pulumi.decodeString,
      ),
      submissionTimeoutLoggingDisabled: pulumi.decodeOptionalInput(
        map['submissionTimeoutLoggingDisabled'],
        pulumi.decodeBool,
      ),
      timeoutAction: pulumi.decodeOptionalInput(
        map['timeoutAction'],
        pulumi.decodeString,
      ),
    );
  }
}
