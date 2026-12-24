// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_config_counter_options_custom_field_response_compute_v1.dart';

/// This is deprecated and has no effect. Do not use.
class const LogConfigCounterOptionsResponseComputeV1({
  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<
    List<LogConfigCounterOptionsCustomFieldResponseComputeV1>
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
            List<LogConfigCounterOptionsCustomFieldResponseComputeV1>,
            List<Map<String, dynamic>>
          >(
            customFields,
            (value) =>
                pulumi.Input.encodeList<
                  LogConfigCounterOptionsCustomFieldResponseComputeV1,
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
          LogConfigCounterOptionsCustomFieldResponseComputeV1.fromMap,
        ),
      ),
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
      metric: pulumi.decodeInput(map['metric'], pulumi.decodeString),
    );
  }
}
