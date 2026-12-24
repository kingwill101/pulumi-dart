// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TelemetryRuleForOrganizationRuleDestinationConfigurationElbLoadBalancerLoggingParameters({
  /// Delimiter character used to separate fields in ELB access log entries when using plain text format.
  final pulumi.Input<String?>? fieldDelimiter,

  /// Format for ELB access log entries. Valid values: `plain-text`, `json`.
  final pulumi.Input<String?>? outputFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldDelimiter': ?fieldDelimiter,
      'outputFormat': ?outputFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldDelimiter: pulumi.decodeOptionalInput(
        map['fieldDelimiter'],
        pulumi.decodeString,
      ),
      outputFormat: pulumi.decodeOptionalInput(
        map['outputFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
