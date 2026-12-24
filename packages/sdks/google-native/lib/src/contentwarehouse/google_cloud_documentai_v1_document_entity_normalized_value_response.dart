// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_type_date_response.dart';
import 'google_type_date_time_response.dart';
import 'google_type_money_response.dart';
import 'google_type_postal_address_response.dart';

/// Parsed and normalized entity value.
class const GoogleCloudDocumentaiV1DocumentEntityNormalizedValueResponse({
  /// Postal address. See also: https://github.com/googleapis/googleapis/blob/master/google/type/postal_address.proto
  required final pulumi.Input<GoogleTypePostalAddressResponse> addressValue,

  /// Boolean value. Can be used for entities with binary values, or for checkboxes.
  required final pulumi.Input<bool> booleanValue,

  /// Date value. Includes year, month, day. See also: https://github.com/googleapis/googleapis/blob/master/google/type/date.proto
  required final pulumi.Input<GoogleTypeDateResponse> dateValue,

  /// DateTime value. Includes date, time, and timezone. See also: https://github.com/googleapis/googleapis/blob/master/google/type/datetime.proto
  required final pulumi.Input<GoogleTypeDateTimeResponse> datetimeValue,

  /// Float value.
  required final pulumi.Input<double> floatValue,

  /// Integer value.
  required final pulumi.Input<int> integerValue,

  /// Money value. See also: https://github.com/googleapis/googleapis/blob/master/google/type/money.proto
  required final pulumi.Input<GoogleTypeMoneyResponse> moneyValue,

  /// Optional. An optional field to store a normalized string. For some entity types, one of respective `structured_value` fields may also be populated. Also not all the types of `structured_value` will be normalized. For example, some processors may not generate `float` or `integer` normalized text by default. Below are sample formats mapped to structured values. - Money/Currency type (`money_value`) is in the ISO 4217 text format. - Date type (`date_value`) is in the ISO 8601 text format. - Datetime type (`datetime_value`) is in the ISO 8601 text format.
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressValue':
          pulumi.Input.mapInputValue<
            GoogleTypePostalAddressResponse,
            Map<String, dynamic>
          >(addressValue, (value) => value.toMap()),
      'booleanValue': booleanValue,
      'dateValue':
          pulumi.Input.mapInputValue<
            GoogleTypeDateResponse,
            Map<String, dynamic>
          >(dateValue, (value) => value.toMap()),
      'datetimeValue':
          pulumi.Input.mapInputValue<
            GoogleTypeDateTimeResponse,
            Map<String, dynamic>
          >(datetimeValue, (value) => value.toMap()),
      'floatValue': floatValue,
      'integerValue': integerValue,
      'moneyValue':
          pulumi.Input.mapInputValue<
            GoogleTypeMoneyResponse,
            Map<String, dynamic>
          >(moneyValue, (value) => value.toMap()),
      'text': text,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressValue: pulumi.decodeObjectInput(
        map['addressValue'],
        GoogleTypePostalAddressResponse.fromMap,
      ),
      booleanValue: pulumi.decodeInput(map['booleanValue'], pulumi.decodeBool),
      dateValue: pulumi.decodeObjectInput(
        map['dateValue'],
        GoogleTypeDateResponse.fromMap,
      ),
      datetimeValue: pulumi.decodeObjectInput(
        map['datetimeValue'],
        GoogleTypeDateTimeResponse.fromMap,
      ),
      floatValue: pulumi.decodeInput(map['floatValue'], pulumi.decodeNumber),
      integerValue: pulumi.decodeInput(map['integerValue'], pulumi.decodeInt),
      moneyValue: pulumi.decodeObjectInput(
        map['moneyValue'],
        GoogleTypeMoneyResponse.fromMap,
      ),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
