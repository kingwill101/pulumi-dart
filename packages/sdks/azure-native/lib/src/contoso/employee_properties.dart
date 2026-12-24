// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Employee properties
class const EmployeeProperties({
  /// Age of employee
  final pulumi.Input<int?>? age,

  /// City of employee
  final pulumi.Input<String?>? city,

  /// Profile of employee
  final pulumi.Input<String?>? profile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'age': ?age, 'city': ?city, 'profile': ?profile};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      age: pulumi.decodeOptionalInput(map['age'], pulumi.decodeInt),
      city: pulumi.decodeOptionalInput(map['city'], pulumi.decodeString),
      profile: pulumi.decodeOptionalInput(map['profile'], pulumi.decodeString),
    );
  }
}
