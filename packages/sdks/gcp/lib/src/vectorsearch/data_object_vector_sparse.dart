// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataObjectVectorSparse({
  /// The indices corresponding to the entries in `values`. Must
  /// have the same length as `values`.
  required final pulumi.Input<List<int>> indices,

  /// The non-zero float values of the sparse vector.
  required final pulumi.Input<List<double>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'indices': indices, 'values': values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      indices: pulumi.decodeInput(
        map['indices'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
    );
  }
}
