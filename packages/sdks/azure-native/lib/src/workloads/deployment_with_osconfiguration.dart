import 'package:pulumi/pulumi.dart' as pulumi;

import 'external_installation_software_configuration.dart';
import 'os_sap_configuration.dart';
import 'sapinstall_without_osconfig_software_configuration.dart';
import 'service_initiated_software_configuration.dart';
import 'single_server_configuration.dart';
import 'three_tier_configuration.dart';

/// Deployment along with OS Configuration.
class const DeploymentWithOSConfiguration({
  /// The geo-location where the SAP system is to be created.
  final pulumi.Input<String?>? appLocation,

  /// The configuration Type.
  /// Expected value is 'DeploymentWithOSConfig'.
  required final pulumi.Input<String> configurationType,

  /// The infrastructure configuration.
  final pulumi.Input<dynamic>? infrastructureConfiguration,

  /// The OS and SAP configuration.
  final pulumi.Input<OsSapConfiguration?>? osSapConfiguration,

  /// The software configuration.
  final pulumi.Input<dynamic>? softwareConfiguration,
}) {
  /// Typed view of [infrastructureConfiguration].
  pulumi.Output<DeploymentWithOSConfigurationInfrastructureConfigurationUnion?>?
  get infrastructureConfigurationValue => switch (infrastructureConfiguration) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        DeploymentWithOSConfigurationInfrastructureConfigurationUnion?
      >(
        input,
        (value) => value == null
            ? null
            : DeploymentWithOSConfigurationInfrastructureConfigurationUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [softwareConfiguration].
  pulumi.Output<DeploymentWithOSConfigurationSoftwareConfigurationUnion?>?
  get softwareConfigurationValue => switch (softwareConfiguration) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        DeploymentWithOSConfigurationSoftwareConfigurationUnion?
      >(
        input,
        (value) => value == null
            ? null
            : DeploymentWithOSConfigurationSoftwareConfigurationUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appLocation': ?appLocation,
      'configurationType': configurationType,
      'infrastructureConfiguration': ?infrastructureConfiguration,
      'osSapConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OsSapConfiguration,
            Map<String, dynamic>
          >(osSapConfiguration, (value) => value.toMap()),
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
      osSapConfiguration: pulumi.decodeOptionalObjectInput(
        map['osSapConfiguration'],
        OsSapConfiguration.fromMap,
      ),
      softwareConfiguration: pulumi.decodeOptionalInput(
        map['softwareConfiguration'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'deploymentType' wire property.
sealed class DeploymentWithOSConfigurationInfrastructureConfigurationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DeploymentWithOSConfigurationInfrastructureConfigurationUnion item => item,
    SingleServerConfiguration item =>
      DeploymentWithOSConfigurationInfrastructureConfigurationUnionAsSingleServerConfiguration(
        item,
      ),
    ThreeTierConfiguration item =>
      DeploymentWithOSConfigurationInfrastructureConfigurationUnionAsThreeTierConfiguration(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DeploymentWithOSConfigurationInfrastructureConfigurationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DeploymentWithOSConfigurationInfrastructureConfigurationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['deploymentType']) {
    'SingleServer' =>
      DeploymentWithOSConfigurationInfrastructureConfigurationUnionAsSingleServerConfiguration(
        SingleServerConfiguration.fromMap(map),
      ),
    'ThreeTier' =>
      DeploymentWithOSConfigurationInfrastructureConfigurationUnionAsThreeTierConfiguration(
        ThreeTierConfiguration.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DeploymentWithOSConfigurationInfrastructureConfigurationUnion discriminator',
    ),
  };
}

final class const DeploymentWithOSConfigurationInfrastructureConfigurationUnionAsSingleServerConfiguration(
  final SingleServerConfiguration value,
) extends DeploymentWithOSConfigurationInfrastructureConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'deploymentType': 'SingleServer',
    ...value.toMap(),
  };
}

final class const DeploymentWithOSConfigurationInfrastructureConfigurationUnionAsThreeTierConfiguration(
  final ThreeTierConfiguration value,
) extends DeploymentWithOSConfigurationInfrastructureConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'deploymentType': 'ThreeTier',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'softwareInstallationType' wire property.
sealed class DeploymentWithOSConfigurationSoftwareConfigurationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DeploymentWithOSConfigurationSoftwareConfigurationUnion item => item,
    ExternalInstallationSoftwareConfiguration item =>
      DeploymentWithOSConfigurationSoftwareConfigurationUnionAsExternalInstallationSoftwareConfiguration(
        item,
      ),
    SAPInstallWithoutOSConfigSoftwareConfiguration item =>
      DeploymentWithOSConfigurationSoftwareConfigurationUnionAsSAPInstallWithoutOSConfigSoftwareConfiguration(
        item,
      ),
    ServiceInitiatedSoftwareConfiguration item =>
      DeploymentWithOSConfigurationSoftwareConfigurationUnionAsServiceInitiatedSoftwareConfiguration(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DeploymentWithOSConfigurationSoftwareConfigurationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DeploymentWithOSConfigurationSoftwareConfigurationUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['softwareInstallationType']) {
    'External' =>
      DeploymentWithOSConfigurationSoftwareConfigurationUnionAsExternalInstallationSoftwareConfiguration(
        ExternalInstallationSoftwareConfiguration.fromMap(map),
      ),
    'SAPInstallWithoutOSConfig' =>
      DeploymentWithOSConfigurationSoftwareConfigurationUnionAsSAPInstallWithoutOSConfigSoftwareConfiguration(
        SAPInstallWithoutOSConfigSoftwareConfiguration.fromMap(map),
      ),
    'ServiceInitiated' =>
      DeploymentWithOSConfigurationSoftwareConfigurationUnionAsServiceInitiatedSoftwareConfiguration(
        ServiceInitiatedSoftwareConfiguration.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DeploymentWithOSConfigurationSoftwareConfigurationUnion discriminator',
    ),
  };
}

final class const DeploymentWithOSConfigurationSoftwareConfigurationUnionAsExternalInstallationSoftwareConfiguration(
  final ExternalInstallationSoftwareConfiguration value,
) extends DeploymentWithOSConfigurationSoftwareConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'softwareInstallationType': 'External',
    ...value.toMap(),
  };
}

final class const DeploymentWithOSConfigurationSoftwareConfigurationUnionAsSAPInstallWithoutOSConfigSoftwareConfiguration(
  final SAPInstallWithoutOSConfigSoftwareConfiguration value,
) extends DeploymentWithOSConfigurationSoftwareConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'softwareInstallationType': 'SAPInstallWithoutOSConfig',
    ...value.toMap(),
  };
}

final class const DeploymentWithOSConfigurationSoftwareConfigurationUnionAsServiceInitiatedSoftwareConfiguration(
  final ServiceInitiatedSoftwareConfiguration value,
) extends DeploymentWithOSConfigurationSoftwareConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'softwareInstallationType': 'ServiceInitiated',
    ...value.toMap(),
  };
}
