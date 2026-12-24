// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardDashboardPublishOptionsSheetLayoutElementMaximizationOption({
  /// Availability status. Possibles values: ENABLED, DISABLED.
  final pulumi.Input<String?>? availabilityStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'availabilityStatus': ?availabilityStatus};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityStatus: pulumi.decodeOptionalInput(
        map['availabilityStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
