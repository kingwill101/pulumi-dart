// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The database suspension details. If the database is suspended, this object contains information related to the database's suspension state.
class const SuspensionDetailsResponse({
  /// The starting date and time of the suspension state.
  final pulumi.Input<String?>? suspensionStartDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'suspensionStartDate': ?suspensionStartDate};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      suspensionStartDate: pulumi.decodeOptionalInput(
        map['suspensionStartDate'],
        pulumi.decodeString,
      ),
    );
  }
}
