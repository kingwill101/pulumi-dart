// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The backup properties of the cluster. This includes the earliest restore time and retention settings.
class const BackupPropertiesResponse({
  /// Earliest restore timestamp in UTC ISO8601 format.
  required final pulumi.Input<String> earliestRestoreTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'earliestRestoreTime': earliestRestoreTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      earliestRestoreTime: pulumi.decodeInput(
        map['earliestRestoreTime'],
        pulumi.decodeString,
      ),
    );
  }
}
