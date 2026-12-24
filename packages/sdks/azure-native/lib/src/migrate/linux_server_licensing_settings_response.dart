// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Linux Server licensing settings.
class const LinuxServerLicensingSettingsResponse({
  /// Licence Cost.
  required final pulumi.Input<double> licenseCost,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'licenseCost': licenseCost};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      licenseCost: pulumi.decodeInput(map['licenseCost'], pulumi.decodeNumber),
    );
  }
}
