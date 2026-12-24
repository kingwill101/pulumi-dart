// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AssetsExportJobCondition({
  /// Assets filter, supports the same syntax as asset listing.
  final pulumi.Input<String?>? filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filter': ?filter};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
    );
  }
}
