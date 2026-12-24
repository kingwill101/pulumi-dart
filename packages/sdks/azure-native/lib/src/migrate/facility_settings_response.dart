// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Facility settings.
class const FacilitySettingsResponse({
  /// The facilities cost.
  final pulumi.Input<double?>? facilitiesCostPerKwh,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'facilitiesCostPerKwh': ?facilitiesCostPerKwh};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      facilitiesCostPerKwh: pulumi.decodeOptionalInput(
        map['facilitiesCostPerKwh'],
        pulumi.decodeNumber,
      ),
    );
  }
}
