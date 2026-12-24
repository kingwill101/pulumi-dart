// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Company information of the user to be passed to partners.
class const CompanyInfo({
  /// Business of the company
  final pulumi.Input<String?>? business,

  /// Country of the company location.
  final pulumi.Input<String?>? country,

  /// Domain of the company
  final pulumi.Input<String?>? domain,

  /// Number of employees in the company
  final pulumi.Input<String?>? employeesNumber,

  /// State of the company location.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'business': ?business,
      'country': ?country,
      'domain': ?domain,
      'employeesNumber': ?employeesNumber,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      business: pulumi.decodeOptionalInput(
        map['business'],
        pulumi.decodeString,
      ),
      country: pulumi.decodeOptionalInput(map['country'], pulumi.decodeString),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      employeesNumber: pulumi.decodeOptionalInput(
        map['employeesNumber'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
