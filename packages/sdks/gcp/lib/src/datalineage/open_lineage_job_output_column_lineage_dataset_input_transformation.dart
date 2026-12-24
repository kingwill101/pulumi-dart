// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OpenLineageJobOutputColumnLineageDatasetInputTransformation({
  /// Transformation subtype.
  final pulumi.Input<String?>? subtype,

  /// Transformation type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subtype': ?subtype, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subtype: pulumi.decodeOptionalInput(map['subtype'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
