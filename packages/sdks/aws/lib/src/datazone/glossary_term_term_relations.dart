// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GlossaryTermTermRelations({
  /// String array that classifies the term relations.
  final pulumi.Input<List<String>?>? classifies,
  final pulumi.Input<List<String>?>? isAs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'classifies': ?classifies, 'isAs': ?isAs};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classifies: pulumi.decodeOptionalInput(
        map['classifies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isAs: pulumi.decodeOptionalInput(
        map['isAs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
