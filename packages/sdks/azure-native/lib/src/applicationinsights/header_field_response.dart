// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A header to add to the WebTest.
class const HeaderFieldResponse({
  /// The name of the header.
  final pulumi.Input<String?>? headerFieldName,

  /// The value of the header.
  final pulumi.Input<String?>? headerFieldValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerFieldName': ?headerFieldName,
      'headerFieldValue': ?headerFieldValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerFieldName: pulumi.decodeOptionalInput(
        map['headerFieldName'],
        pulumi.decodeString,
      ),
      headerFieldValue: pulumi.decodeOptionalInput(
        map['headerFieldValue'],
        pulumi.decodeString,
      ),
    );
  }
}
