// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PolyBase settings.
class const PolybaseSettingsResponse({
  /// Determines the number of rows to attempt to retrieve before the PolyBase recalculates the percentage of rejected rows. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? rejectSampleValue,

  /// Reject type.
  final pulumi.Input<String?>? rejectType,

  /// Specifies the value or the percentage of rows that can be rejected before the query fails. Type: number (or Expression with resultType number), minimum: 0.
  final pulumi.Input<dynamic>? rejectValue,

  /// Specifies how to handle missing values in delimited text files when PolyBase retrieves data from the text file. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? useTypeDefault,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rejectSampleValue': ?rejectSampleValue,
      'rejectType': ?rejectType,
      'rejectValue': ?rejectValue,
      'useTypeDefault': ?useTypeDefault,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rejectSampleValue: pulumi.decodeOptionalInput(
        map['rejectSampleValue'],
        (value) => value,
      ),
      rejectType: pulumi.decodeOptionalInput(
        map['rejectType'],
        pulumi.decodeString,
      ),
      rejectValue: pulumi.decodeOptionalInput(
        map['rejectValue'],
        (value) => value,
      ),
      useTypeDefault: pulumi.decodeOptionalInput(
        map['useTypeDefault'],
        (value) => value,
      ),
    );
  }
}
