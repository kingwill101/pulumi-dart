// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An NS record.
class const NsRecordResponse({
  /// The name server name for this NS record.
  final pulumi.Input<String?>? nsdname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nsdname': ?nsdname};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nsdname: pulumi.decodeOptionalInput(map['nsdname'], pulumi.decodeString),
    );
  }
}
