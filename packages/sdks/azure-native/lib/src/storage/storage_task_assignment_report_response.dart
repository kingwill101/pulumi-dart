// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The storage task assignment report
class const StorageTaskAssignmentReportResponse({
  /// The container prefix for the location of storage task assignment report
  required final pulumi.Input<String> prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'prefix': prefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString));
  }
}
