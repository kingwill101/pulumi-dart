// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Windows Server licensing settings.
class const WindowsServerLicensingSettingsResponse({
  /// Licence Cost.
  required final pulumi.Input<double> licenseCost,

  /// Licenses per core.
  required final pulumi.Input<int> licensesPerCore,

  /// Software assurance (SA) cost.
  required final pulumi.Input<double> softwareAssuranceCost,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'licenseCost': licenseCost,
      'licensesPerCore': licensesPerCore,
      'softwareAssuranceCost': softwareAssuranceCost,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      licenseCost: pulumi.decodeInput(map['licenseCost'], pulumi.decodeNumber),
      licensesPerCore: pulumi.decodeInput(
        map['licensesPerCore'],
        pulumi.decodeInt,
      ),
      softwareAssuranceCost: pulumi.decodeInput(
        map['softwareAssuranceCost'],
        pulumi.decodeNumber,
      ),
    );
  }
}
