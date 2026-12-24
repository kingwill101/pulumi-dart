// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QueryLoggingConfigurationDestinationFilters({
  /// Query Samples Processed (QSP) threshold above which queries will be logged. Queries processing more samples than this threshold will be captured in logs.
  required final pulumi.Input<int> qspThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'qspThreshold': qspThreshold};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      qspThreshold: pulumi.decodeInput(map['qspThreshold'], pulumi.decodeInt),
    );
  }
}
