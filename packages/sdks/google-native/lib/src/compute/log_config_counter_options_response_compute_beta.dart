// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_config_counter_options_custom_field_response_compute_beta.dart';

/// This is deprecated and has no effect. Do not use.
class const LogConfigCounterOptionsResponseComputeBeta({
  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<
    List<LogConfigCounterOptionsCustomFieldResponseComputeBeta>
  >
  customFields,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<String> field,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<String> metric,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customFields':
          pulumi.Input.mapInputValue<
            List<LogConfigCounterOptionsCustomFieldResponseComputeBeta>,
            List<Map<String, dynamic>>
          >(
            customFields,
            (value) =>
                pulumi.Input.encodeList<
                  LogConfigCounterOptionsCustomFieldResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'field': field,
      'metric': metric,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customFields: pulumi.decodeInput(
        map['customFields'],
        (value) => pulumi.decodeObjectList(
          value,
          LogConfigCounterOptionsCustomFieldResponseComputeBeta.fromMap,
        ),
      ),
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
      metric: pulumi.decodeInput(map['metric'], pulumi.decodeString),
    );
  }
}
