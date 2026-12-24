// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_type_date_response.dart';
import 'google_type_time_of_day_response.dart';

/// Set of primitive values supported by the system. Note that for the purposes of inspection or transformation, the number of bytes considered to comprise a 'Value' is based on its representation as a UTF-8 encoded string. For example, if 'integer_value' is set to 123456789, the number of bytes would be counted as 9, even though an int64 only holds up to 8 bytes of data.
class const GooglePrivacyDlpV2ValueResponse({
  /// boolean
  required final pulumi.Input<bool> booleanValue,

  /// date
  required final pulumi.Input<GoogleTypeDateResponse> dateValue,

  /// day of week
  required final pulumi.Input<String> dayOfWeekValue,

  /// float
  required final pulumi.Input<double> floatValue,

  /// integer
  required final pulumi.Input<String> integerValue,

  /// string
  required final pulumi.Input<String> stringValue,

  /// time of day
  required final pulumi.Input<GoogleTypeTimeOfDayResponse> timeValue,

  /// timestamp
  required final pulumi.Input<String> timestampValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanValue': booleanValue,
      'dateValue':
          pulumi.Input.mapInputValue<
            GoogleTypeDateResponse,
            Map<String, dynamic>
          >(dateValue, (value) => value.toMap()),
      'dayOfWeekValue': dayOfWeekValue,
      'floatValue': floatValue,
      'integerValue': integerValue,
      'stringValue': stringValue,
      'timeValue':
          pulumi.Input.mapInputValue<
            GoogleTypeTimeOfDayResponse,
            Map<String, dynamic>
          >(timeValue, (value) => value.toMap()),
      'timestampValue': timestampValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      booleanValue: pulumi.decodeInput(map['booleanValue'], pulumi.decodeBool),
      dateValue: pulumi.decodeObjectInput(
        map['dateValue'],
        GoogleTypeDateResponse.fromMap,
      ),
      dayOfWeekValue: pulumi.decodeInput(
        map['dayOfWeekValue'],
        pulumi.decodeString,
      ),
      floatValue: pulumi.decodeInput(map['floatValue'], pulumi.decodeNumber),
      integerValue: pulumi.decodeInput(
        map['integerValue'],
        pulumi.decodeString,
      ),
      stringValue: pulumi.decodeInput(map['stringValue'], pulumi.decodeString),
      timeValue: pulumi.decodeObjectInput(
        map['timeValue'],
        GoogleTypeTimeOfDayResponse.fromMap,
      ),
      timestampValue: pulumi.decodeInput(
        map['timestampValue'],
        pulumi.decodeString,
      ),
    );
  }
}
