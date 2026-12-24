// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The current Term object.
class const ProfessionalServicePropertiesResponseTerm({
  /// The end date of the current term
  final pulumi.Input<String?>? endDate,

  /// The start date of the current term
  final pulumi.Input<String?>? startDate,

  /// The unit term eg P1M,P1Y,P2Y,P3Y meaning month,1year,2year,3year respectively
  final pulumi.Input<String?>? termUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endDate': ?endDate,
      'startDate': ?startDate,
      'termUnit': ?termUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endDate: pulumi.decodeOptionalInput(map['endDate'], pulumi.decodeString),
      startDate: pulumi.decodeOptionalInput(
        map['startDate'],
        pulumi.decodeString,
      ),
      termUnit: pulumi.decodeOptionalInput(
        map['termUnit'],
        pulumi.decodeString,
      ),
    );
  }
}
