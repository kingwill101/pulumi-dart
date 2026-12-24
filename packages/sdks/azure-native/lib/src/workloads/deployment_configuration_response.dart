// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Deployment Configuration.
class const DeploymentConfigurationResponse({
  /// The geo-location where the SAP system is to be created.
  final pulumi.Input<String?>? appLocation,

  /// The configuration Type.
  /// Expected value is 'Deployment'.
  required final pulumi.Input<String> configurationType,

  /// The infrastructure configuration.
  final pulumi.Input<dynamic>? infrastructureConfiguration,

  /// The software configuration.
  final pulumi.Input<dynamic>? softwareConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appLocation': ?appLocation,
      'configurationType': configurationType,
      'infrastructureConfiguration': ?infrastructureConfiguration,
      'softwareConfiguration': ?softwareConfiguration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appLocation: pulumi.decodeOptionalInput(
        map['appLocation'],
        pulumi.decodeString,
      ),
      configurationType: pulumi.decodeInput(
        map['configurationType'],
        pulumi.decodeString,
      ),
      infrastructureConfiguration: pulumi.decodeOptionalInput(
        map['infrastructureConfiguration'],
        (value) => value,
      ),
      softwareConfiguration: pulumi.decodeOptionalInput(
        map['softwareConfiguration'],
        (value) => value,
      ),
    );
  }
}
