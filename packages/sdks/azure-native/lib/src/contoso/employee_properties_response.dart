// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Employee properties
class const EmployeePropertiesResponse({
  /// Age of employee
  final pulumi.Input<int?>? age,

  /// City of employee
  final pulumi.Input<String?>? city,

  /// Profile of employee
  final pulumi.Input<String?>? profile,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'age': ?age,
      'city': ?city,
      'profile': ?profile,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      age: pulumi.decodeOptionalInput(map['age'], pulumi.decodeInt),
      city: pulumi.decodeOptionalInput(map['city'], pulumi.decodeString),
      profile: pulumi.decodeOptionalInput(map['profile'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
