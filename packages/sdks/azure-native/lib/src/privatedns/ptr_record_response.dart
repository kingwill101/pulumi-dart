// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A PTR record.
class const PtrRecordResponse({
  /// The PTR target domain name for this PTR record.
  final pulumi.Input<String?>? ptrdname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ptrdname': ?ptrdname};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ptrdname: pulumi.decodeOptionalInput(
        map['ptrdname'],
        pulumi.decodeString,
      ),
    );
  }
}
