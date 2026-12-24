// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableGlobalTableWitness({
  /// Name of the AWS Region that serves as a witness for the MRSC global table.
  final pulumi.Input<String?>? regionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'regionName': ?regionName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regionName: pulumi.decodeOptionalInput(
        map['regionName'],
        pulumi.decodeString,
      ),
    );
  }
}
