// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Representation for transformation matrix, intended to be compatible and used with OpenCV format for image manipulation.
class const GoogleCloudDocumentaiV1DocumentPageMatrixResponse({
  /// Number of columns in the matrix.
  required final pulumi.Input<int> cols,

  /// The matrix data.
  required final pulumi.Input<String> data,

  /// Number of rows in the matrix.
  required final pulumi.Input<int> rows,

  /// This encodes information about what data type the matrix uses. For example, 0 (CV_8U) is an unsigned 8-bit image. For the full list of OpenCV primitive data types, please refer to https://docs.opencv.org/4.3.0/d1/d1b/group__core__hal__interface.html
  required final pulumi.Input<int> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cols': cols,
      'data': data,
      'rows': rows,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cols: pulumi.decodeInput(map['cols'], pulumi.decodeInt),
      data: pulumi.decodeInput(map['data'], pulumi.decodeString),
      rows: pulumi.decodeInput(map['rows'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeInt),
    );
  }
}
