// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_deidentify_template_deidentify_config_record_transformations_field_transformation_info_type_transformations_transformation_primitive_transformation_replace_config_new_value_date_value.dart';
import 'prevention_deidentify_template_deidentify_config_record_transformations_field_transformation_info_type_transformations_transformation_primitive_transformation_replace_config_new_value_time_value.dart';

class const PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsFieldTransformationInfoTypeTransformationsTransformationPrimitiveTransformationReplaceConfigNewValue({
  /// A boolean value.
  final pulumi.Input<bool?>? booleanValue,

  /// Represents a whole or partial calendar date.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsFieldTransformationInfoTypeTransformationsTransformationPrimitiveTransformationReplaceConfigNewValueDateValue?
  >?
  dateValue,

  /// Represents a day of the week.
  /// Possible values are: `MONDAY`, `TUESDAY`, `WEDNESDAY`, `THURSDAY`, `FRIDAY`, `SATURDAY`, `SUNDAY`.
  final pulumi.Input<String?>? dayOfWeekValue,

  /// A float value.
  final pulumi.Input<double?>? floatValue,

  /// An integer value (int64 format)
  final pulumi.Input<String?>? integerValue,

  /// A string value.
  final pulumi.Input<String?>? stringValue,

  /// Represents a time of day.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsFieldTransformationInfoTypeTransformationsTransformationPrimitiveTransformationReplaceConfigNewValueTimeValue?
  >?
  timeValue,

  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits.
  /// Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? timestampValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanValue': ?booleanValue,
      'dateValue':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsFieldTransformationInfoTypeTransformationsTransformationPrimitiveTransformationReplaceConfigNewValueDateValue,
            Map<String, dynamic>
          >(dateValue, (value) => value.toMap()),
      'dayOfWeekValue': ?dayOfWeekValue,
      'floatValue': ?floatValue,
      'integerValue': ?integerValue,
      'stringValue': ?stringValue,
      'timeValue':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsFieldTransformationInfoTypeTransformationsTransformationPrimitiveTransformationReplaceConfigNewValueTimeValue,
            Map<String, dynamic>
          >(timeValue, (value) => value.toMap()),
      'timestampValue': ?timestampValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      booleanValue: pulumi.decodeOptionalInput(
        map['booleanValue'],
        pulumi.decodeBool,
      ),
      dateValue: pulumi.decodeOptionalObjectInput(
        map['dateValue'],
        PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsFieldTransformationInfoTypeTransformationsTransformationPrimitiveTransformationReplaceConfigNewValueDateValue
            .fromMap,
      ),
      dayOfWeekValue: pulumi.decodeOptionalInput(
        map['dayOfWeekValue'],
        pulumi.decodeString,
      ),
      floatValue: pulumi.decodeOptionalInput(
        map['floatValue'],
        pulumi.decodeNumber,
      ),
      integerValue: pulumi.decodeOptionalInput(
        map['integerValue'],
        pulumi.decodeString,
      ),
      stringValue: pulumi.decodeOptionalInput(
        map['stringValue'],
        pulumi.decodeString,
      ),
      timeValue: pulumi.decodeOptionalObjectInput(
        map['timeValue'],
        PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsFieldTransformationInfoTypeTransformationsTransformationPrimitiveTransformationReplaceConfigNewValueTimeValue
            .fromMap,
      ),
      timestampValue: pulumi.decodeOptionalInput(
        map['timestampValue'],
        pulumi.decodeString,
      ),
    );
  }
}
