// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A contact person for the entry.
class const GoogleCloudDatacatalogV1ContactsPerson({
  /// Designation of the person, for example, Data Steward.
  final pulumi.Input<String?>? designation,

  /// Email of the person in the format of `john.doe@xyz`, ``, or `John Doe`.
  final pulumi.Input<String?>? email,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'designation': ?designation, 'email': ?email};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      designation: pulumi.decodeOptionalInput(
        map['designation'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
    );
  }
}
