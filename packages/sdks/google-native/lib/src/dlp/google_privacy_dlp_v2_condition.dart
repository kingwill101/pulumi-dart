// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_condition_operator.dart';
import 'google_privacy_dlp_v2_field_id.dart';
import 'google_privacy_dlp_v2_value.dart';

/// The field type of `value` and `field` do not need to match to be considered equal, but not all comparisons are possible. EQUAL_TO and NOT_EQUAL_TO attempt to compare even with incompatible types, but all other comparisons are invalid with incompatible types. A `value` of type: - `string` can be compared against all other types - `boolean` can only be compared against other booleans - `integer` can be compared against doubles or a string if the string value can be parsed as an integer. - `double` can be compared against integers or a string if the string can be parsed as a double. - `Timestamp` can be compared against strings in RFC 3339 date string format. - `TimeOfDay` can be compared against timestamps and strings in the format of 'HH:mm:ss'. If we fail to compare do to type mismatch, a warning will be given and the condition will evaluate to false.
class const GooglePrivacyDlpV2Condition({
  /// Field within the record this condition is evaluated against.
  required final pulumi.Input<GooglePrivacyDlpV2FieldId> field,

  /// Operator used to compare the field or infoType to the value.
  required final pulumi.Input<GooglePrivacyDlpV2ConditionOperator> operator,

  /// Value to compare against. [Mandatory, except for `EXISTS` tests.]
  final pulumi.Input<GooglePrivacyDlpV2Value?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'field':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2FieldId,
            Map<String, dynamic>
          >(field, (value) => value.toMap()),
      'operator':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ConditionOperator,
            String
          >(operator, (value) => value.wireValue),
      'value':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2Value,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeObjectInput(
        map['field'],
        GooglePrivacyDlpV2FieldId.fromMap,
      ),
      operator: pulumi.decodeEnumInput(
        map['operator'],
        GooglePrivacyDlpV2ConditionOperator.fromValue,
      ),
      value: pulumi.decodeOptionalObjectInput(
        map['value'],
        GooglePrivacyDlpV2Value.fromMap,
      ),
    );
  }
}
