// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of MonthlyTransfer
class const MonthlyTransferResponse({
  /// GbPerMonthAllocated of the Instance.
  final pulumi.Input<String?>? gbPerMonthAllocated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'gbPerMonthAllocated': ?gbPerMonthAllocated};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gbPerMonthAllocated: pulumi.decodeOptionalInput(
        map['gbPerMonthAllocated'],
        pulumi.decodeString,
      ),
    );
  }
}
