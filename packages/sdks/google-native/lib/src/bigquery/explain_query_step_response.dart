// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExplainQueryStepResponse({
  /// Machine-readable operation type.
  required final pulumi.Input<String> kind,

  /// Human-readable stage descriptions.
  required final pulumi.Input<List<String>> substeps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kind': kind, 'substeps': substeps};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      substeps: pulumi.decodeInput(
        map['substeps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
