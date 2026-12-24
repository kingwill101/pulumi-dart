// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IcebergCatalogFederatedCatalogOptionsRefreshOptionsRefreshSchedule({
  /// The interval between metadata refreshes, expressed as a duration
  /// string (e.g., `300s`).
  /// The value must be at least 300s or 0s to disable refresh.
  final pulumi.Input<String?>? refreshInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'refreshInterval': ?refreshInterval};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      refreshInterval: pulumi.decodeOptionalInput(
        map['refreshInterval'],
        pulumi.decodeString,
      ),
    );
  }
}
