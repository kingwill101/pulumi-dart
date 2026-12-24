// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_logging_gws_field_limits_response.dart';
import 'enterprise_crm_logging_gws_sanitize_options_response.dart';

/// The LogSettings define the logging attributes for an event property. These attributes are used to map the property to the parameter in the log proto. Also used to define scrubbing/truncation behavior and PII information.
class const EnterpriseCrmEventbusProtoLogSettingsResponse({
  /// The name of corresponding logging field of the event property. If omitted, assumes the same name as the event property key.
  required final pulumi.Input<String> logFieldName,

  /// Contains the scrubbing options, such as whether to scrub, obfuscate, etc.
  required final pulumi.Input<EnterpriseCrmLoggingGwsSanitizeOptionsResponse>
  sanitizeOptions,
  required final pulumi.Input<String> seedPeriod,
  required final pulumi.Input<String> seedScope,

  /// Contains the field limits for shortening, such as max string length and max array length.
  required final pulumi.Input<EnterpriseCrmLoggingGwsFieldLimitsResponse>
  shorteningLimits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logFieldName': logFieldName,
      'sanitizeOptions':
          pulumi.Input.mapInputValue<
            EnterpriseCrmLoggingGwsSanitizeOptionsResponse,
            Map<String, dynamic>
          >(sanitizeOptions, (value) => value.toMap()),
      'seedPeriod': seedPeriod,
      'seedScope': seedScope,
      'shorteningLimits':
          pulumi.Input.mapInputValue<
            EnterpriseCrmLoggingGwsFieldLimitsResponse,
            Map<String, dynamic>
          >(shorteningLimits, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logFieldName: pulumi.decodeInput(
        map['logFieldName'],
        pulumi.decodeString,
      ),
      sanitizeOptions: pulumi.decodeObjectInput(
        map['sanitizeOptions'],
        EnterpriseCrmLoggingGwsSanitizeOptionsResponse.fromMap,
      ),
      seedPeriod: pulumi.decodeInput(map['seedPeriod'], pulumi.decodeString),
      seedScope: pulumi.decodeInput(map['seedScope'], pulumi.decodeString),
      shorteningLimits: pulumi.decodeObjectInput(
        map['shorteningLimits'],
        EnterpriseCrmLoggingGwsFieldLimitsResponse.fromMap,
      ),
    );
  }
}
