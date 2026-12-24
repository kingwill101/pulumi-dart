// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A CNAME record.
class const CnameRecordResponse({
  /// The canonical name for this CNAME record.
  final pulumi.Input<String?>? cname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cname': ?cname};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cname: pulumi.decodeOptionalInput(map['cname'], pulumi.decodeString),
    );
  }
}
