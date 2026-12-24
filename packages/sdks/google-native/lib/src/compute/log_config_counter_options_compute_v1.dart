// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_config_counter_options_custom_field_compute_v1.dart';

/// This is deprecated and has no effect. Do not use.
class const LogConfigCounterOptionsComputeV1({
  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<List<LogConfigCounterOptionsCustomFieldComputeV1>?>?
  customFields,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<String?>? field,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<String?>? metric,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<LogConfigCounterOptionsCustomFieldComputeV1>,
            List<Map<String, dynamic>>
          >(
            customFields,
            (value) =>
                pulumi.Input.encodeList<
                  LogConfigCounterOptionsCustomFieldComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'field': ?field,
      'metric': ?metric,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customFields: pulumi.decodeOptionalInput(
        map['customFields'],
        (value) => pulumi.decodeObjectList(
          value,
          LogConfigCounterOptionsCustomFieldComputeV1.fromMap,
        ),
      ),
      field: pulumi.decodeOptionalInput(map['field'], pulumi.decodeString),
      metric: pulumi.decodeOptionalInput(map['metric'], pulumi.decodeString),
    );
  }
}
