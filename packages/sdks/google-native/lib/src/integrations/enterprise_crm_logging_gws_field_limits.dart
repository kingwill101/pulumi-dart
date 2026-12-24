// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_logging_gws_field_limits_log_action.dart';
import 'enterprise_crm_logging_gws_field_limits_log_type_item.dart';
import 'enterprise_crm_logging_gws_field_limits_shortener_type.dart';

/// Describes string and array limits when writing to logs. When a limit is exceeded the *shortener_type* describes how to shorten the field. next_id: 6
class const EnterpriseCrmLoggingGwsFieldLimits({
  final pulumi.Input<EnterpriseCrmLoggingGwsFieldLimitsLogAction?>? logAction,

  /// To which type(s) of logs the limits apply.
  final pulumi.Input<List<EnterpriseCrmLoggingGwsFieldLimitsLogTypeItem>?>?
  logType,

  /// maximum array size. If the array exceds this size, the field (list) is truncated.
  final pulumi.Input<int?>? maxArraySize,

  /// maximum string length. If the field exceeds this amount the field is shortened.
  final pulumi.Input<int?>? maxStringLength,
  final pulumi.Input<EnterpriseCrmLoggingGwsFieldLimitsShortenerType?>?
  shortenerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logAction':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmLoggingGwsFieldLimitsLogAction,
            String
          >(logAction, (value) => value.wireValue),
      'logType':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnterpriseCrmLoggingGwsFieldLimitsLogTypeItem>,
            List<String>
          >(
            logType,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmLoggingGwsFieldLimitsLogTypeItem,
                  String
                >(value, (value) => value.wireValue),
          ),
      'maxArraySize': ?maxArraySize,
      'maxStringLength': ?maxStringLength,
      'shortenerType':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmLoggingGwsFieldLimitsShortenerType,
            String
          >(shortenerType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logAction: pulumi.decodeEnumOptionalInput(
        map['logAction'],
        EnterpriseCrmLoggingGwsFieldLimitsLogAction.fromValue,
      ),
      logType: pulumi.decodeOptionalInput(
        map['logType'],
        (value) => pulumi.decodeEnumList(
          value,
          EnterpriseCrmLoggingGwsFieldLimitsLogTypeItem.fromValue,
        ),
      ),
      maxArraySize: pulumi.decodeOptionalInput(
        map['maxArraySize'],
        pulumi.decodeInt,
      ),
      maxStringLength: pulumi.decodeOptionalInput(
        map['maxStringLength'],
        pulumi.decodeInt,
      ),
      shortenerType: pulumi.decodeEnumOptionalInput(
        map['shortenerType'],
        EnterpriseCrmLoggingGwsFieldLimitsShortenerType.fromValue,
      ),
    );
  }
}
