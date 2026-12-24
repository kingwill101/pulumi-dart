import 'package:pulumi/pulumi.dart' as pulumi;

import 'external_installation_software_configuration.dart';
import 'sapinstall_without_osconfig_software_configuration.dart';
import 'service_initiated_software_configuration.dart';
import 'single_server_configuration.dart';
import 'three_tier_configuration.dart';

/// Deployment Configuration.
class const DeploymentConfiguration({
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
  /// Typed view of [infrastructureConfiguration].
  pulumi.Output<DeploymentConfigurationInfrastructureConfigurationUnion?>?
  get infrastructureConfigurationValue => switch (infrastructureConfiguration) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        DeploymentConfigurationInfrastructureConfigurationUnion?
      >(
        input,
        (value) => value == null
            ? null
            : DeploymentConfigurationInfrastructureConfigurationUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [softwareConfiguration].
  pulumi.Output<DeploymentConfigurationSoftwareConfigurationUnion?>?
  get softwareConfigurationValue => switch (softwareConfiguration) {
    null => null,
    final input =>
      pulumi
          .decodeUnionInput<DeploymentConfigurationSoftwareConfigurationUnion?>(
            input,
            (value) => value == null
                ? null
                : DeploymentConfigurationSoftwareConfigurationUnion.fromValue(
                    value,
                  ),
          ),
  };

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

/// Typed variants selected by the 'deploymentType' wire property.
sealed class DeploymentConfigurationInfrastructureConfigurationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DeploymentConfigurationInfrastructureConfigurationUnion item => item,
    SingleServerConfiguration item =>
      DeploymentConfigurationInfrastructureConfigurationUnionAsSingleServerConfiguration(
        item,
      ),
    ThreeTierConfiguration item =>
      DeploymentConfigurationInfrastructureConfigurationUnionAsThreeTierConfiguration(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DeploymentConfigurationInfrastructureConfigurationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DeploymentConfigurationInfrastructureConfigurationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['deploymentType']) {
    'SingleServer' =>
      DeploymentConfigurationInfrastructureConfigurationUnionAsSingleServerConfiguration(
        SingleServerConfiguration.fromMap(map),
      ),
    'ThreeTier' =>
      DeploymentConfigurationInfrastructureConfigurationUnionAsThreeTierConfiguration(
        ThreeTierConfiguration.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DeploymentConfigurationInfrastructureConfigurationUnion discriminator',
    ),
  };
}

final class const DeploymentConfigurationInfrastructureConfigurationUnionAsSingleServerConfiguration(
  final SingleServerConfiguration value,
) extends DeploymentConfigurationInfrastructureConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'deploymentType': 'SingleServer',
    ...value.toMap(),
  };
}

final class const DeploymentConfigurationInfrastructureConfigurationUnionAsThreeTierConfiguration(
  final ThreeTierConfiguration value,
) extends DeploymentConfigurationInfrastructureConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'deploymentType': 'ThreeTier',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'softwareInstallationType' wire property.
sealed class DeploymentConfigurationSoftwareConfigurationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DeploymentConfigurationSoftwareConfigurationUnion item => item,
    ExternalInstallationSoftwareConfiguration item =>
      DeploymentConfigurationSoftwareConfigurationUnionAsExternalInstallationSoftwareConfiguration(
        item,
      ),
    SAPInstallWithoutOSConfigSoftwareConfiguration item =>
      DeploymentConfigurationSoftwareConfigurationUnionAsSAPInstallWithoutOSConfigSoftwareConfiguration(
        item,
      ),
    ServiceInitiatedSoftwareConfiguration item =>
      DeploymentConfigurationSoftwareConfigurationUnionAsServiceInitiatedSoftwareConfiguration(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DeploymentConfigurationSoftwareConfigurationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DeploymentConfigurationSoftwareConfigurationUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['softwareInstallationType']) {
    'External' =>
      DeploymentConfigurationSoftwareConfigurationUnionAsExternalInstallationSoftwareConfiguration(
        ExternalInstallationSoftwareConfiguration.fromMap(map),
      ),
    'SAPInstallWithoutOSConfig' =>
      DeploymentConfigurationSoftwareConfigurationUnionAsSAPInstallWithoutOSConfigSoftwareConfiguration(
        SAPInstallWithoutOSConfigSoftwareConfiguration.fromMap(map),
      ),
    'ServiceInitiated' =>
      DeploymentConfigurationSoftwareConfigurationUnionAsServiceInitiatedSoftwareConfiguration(
        ServiceInitiatedSoftwareConfiguration.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DeploymentConfigurationSoftwareConfigurationUnion discriminator',
    ),
  };
}

final class const DeploymentConfigurationSoftwareConfigurationUnionAsExternalInstallationSoftwareConfiguration(
  final ExternalInstallationSoftwareConfiguration value,
) extends DeploymentConfigurationSoftwareConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'softwareInstallationType': 'External',
    ...value.toMap(),
  };
}

final class const DeploymentConfigurationSoftwareConfigurationUnionAsSAPInstallWithoutOSConfigSoftwareConfiguration(
  final SAPInstallWithoutOSConfigSoftwareConfiguration value,
) extends DeploymentConfigurationSoftwareConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'softwareInstallationType': 'SAPInstallWithoutOSConfig',
    ...value.toMap(),
  };
}

final class const DeploymentConfigurationSoftwareConfigurationUnionAsServiceInitiatedSoftwareConfiguration(
  final ServiceInitiatedSoftwareConfiguration value,
) extends DeploymentConfigurationSoftwareConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'softwareInstallationType': 'ServiceInitiated',
    ...value.toMap(),
  };
}
