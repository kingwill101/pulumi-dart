// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'telemetry_rule_for_organization_rule_destination_configuration_waf_logging_parameters_redacted_field_single_header.dart';

class const TelemetryRuleForOrganizationRuleDestinationConfigurationWafLoggingParametersRedactedField({
  /// Redact the HTTP method from WAF logs. Set to an empty string to enable redaction.
  final pulumi.Input<String?>? method,

  /// Redact the entire query string from WAF logs. Set to an empty string to enable redaction.
  final pulumi.Input<String?>? queryString,

  /// Redact a specific header by name from WAF logs. See `singleHeader` below.
  final pulumi.Input<
    TelemetryRuleForOrganizationRuleDestinationConfigurationWafLoggingParametersRedactedFieldSingleHeader?
  >?
  singleHeader,

  /// Redact the URI path from WAF logs. Set to an empty string to enable redaction.
  final pulumi.Input<String?>? uriPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'method': ?method,
      'queryString': ?queryString,
      'singleHeader':
          ?pulumi.Input.mapOptionalInputValue<
            TelemetryRuleForOrganizationRuleDestinationConfigurationWafLoggingParametersRedactedFieldSingleHeader,
            Map<String, dynamic>
          >(singleHeader, (value) => value.toMap()),
      'uriPath': ?uriPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      queryString: pulumi.decodeOptionalInput(
        map['queryString'],
        pulumi.decodeString,
      ),
      singleHeader: pulumi.decodeOptionalObjectInput(
        map['singleHeader'],
        TelemetryRuleForOrganizationRuleDestinationConfigurationWafLoggingParametersRedactedFieldSingleHeader
            .fromMap,
      ),
      uriPath: pulumi.decodeOptionalInput(map['uriPath'], pulumi.decodeString),
    );
  }
}
