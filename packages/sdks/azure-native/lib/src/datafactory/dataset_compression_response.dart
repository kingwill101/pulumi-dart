// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The compression method used on a dataset.
class const DatasetCompressionResponse({
  /// The dataset compression level. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? level,

  /// Type of dataset compression. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'level': ?level, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      level: pulumi.decodeOptionalInput(map['level'], (value) => value),
      type: pulumi.decodeInput(map['type'], (value) => value),
    );
  }
}
