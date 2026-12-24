// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL Server licensing settings.
class const SqlServerLicensingSettingsResponse({
  /// Licence cost.
  required final pulumi.Input<double> licenseCost,

  /// Software assurance (SA) cost.
  required final pulumi.Input<double> softwareAssuranceCost,

  /// SQL Server version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'licenseCost': licenseCost,
      'softwareAssuranceCost': softwareAssuranceCost,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      licenseCost: pulumi.decodeInput(map['licenseCost'], pulumi.decodeNumber),
      softwareAssuranceCost: pulumi.decodeInput(
        map['softwareAssuranceCost'],
        pulumi.decodeNumber,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
