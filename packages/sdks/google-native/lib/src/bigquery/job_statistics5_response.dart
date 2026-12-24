// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobStatistics5Response({
  /// Number of logical bytes copied to the destination table.
  required final pulumi.Input<String> copiedLogicalBytes,

  /// Number of rows copied to the destination table.
  required final pulumi.Input<String> copiedRows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copiedLogicalBytes': copiedLogicalBytes,
      'copiedRows': copiedRows,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copiedLogicalBytes: pulumi.decodeInput(
        map['copiedLogicalBytes'],
        pulumi.decodeString,
      ),
      copiedRows: pulumi.decodeInput(map['copiedRows'], pulumi.decodeString),
    );
  }
}
