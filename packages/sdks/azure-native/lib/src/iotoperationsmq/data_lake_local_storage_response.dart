// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DataLake Local Storage details.
class const DataLakeLocalStorageResponse({
  /// Volume name to write to.
  required final pulumi.Input<String> volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'volumeName': volumeName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      volumeName: pulumi.decodeInput(map['volumeName'], pulumi.decodeString),
    );
  }
}
