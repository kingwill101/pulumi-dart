// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_type_money.dart';

/// API call volume range and the fees charged when the total number of API calls is within the range.
class const GoogleCloudApigeeV1RateRange({
  /// Ending value of the range. Set to 0 or `null` for the last range of values.
  final pulumi.Input<String?>? end,

  /// Fee to charge when total number of API calls falls within this range.
  final pulumi.Input<GoogleTypeMoney?>? fee,

  /// Starting value of the range. Set to 0 or `null` for the initial range of values.
  final pulumi.Input<String?>? start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'end': ?end,
      'fee':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleTypeMoney,
            Map<String, dynamic>
          >(fee, (value) => value.toMap()),
      'start': ?start,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      end: pulumi.decodeOptionalInput(map['end'], pulumi.decodeString),
      fee: pulumi.decodeOptionalObjectInput(
        map['fee'],
        GoogleTypeMoney.fromMap,
      ),
      start: pulumi.decodeOptionalInput(map['start'], pulumi.decodeString),
    );
  }
}
