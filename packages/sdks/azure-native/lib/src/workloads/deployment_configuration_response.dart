import 'package:pulumi/pulumi.dart' as pulumi;

import 'external_installation_software_configuration_response.dart';
import 'sapinstall_without_osconfig_software_configuration_response.dart';
import 'service_initiated_software_configuration_response.dart';
import 'single_server_configuration_response.dart';
import 'three_tier_configuration_response.dart';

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
  /// Typed view of [infrastructureConfiguration].
  pulumi.Output<
    DeploymentConfigurationResponseInfrastructureConfigurationUnion?
  >?
  get infrastructureConfigurationValue => switch (infrastructureConfiguration) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        DeploymentConfigurationResponseInfrastructureConfigurationUnion?
      >(
        input,
        (value) => value == null
            ? null
            : DeploymentConfigurationResponseInfrastructureConfigurationUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [softwareConfiguration].
  pulumi.Output<DeploymentConfigurationResponseSoftwareConfigurationUnion?>?
  get softwareConfigurationValue => switch (softwareConfiguration) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        DeploymentConfigurationResponseSoftwareConfigurationUnion?
      >(
        input,
        (value) => value == null
            ? null
            : DeploymentConfigurationResponseSoftwareConfigurationUnion.fromValue(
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
sealed class DeploymentConfigurationResponseInfrastructureConfigurationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DeploymentConfigurationResponseInfrastructureConfigurationUnion item =>
      item,
    SingleServerConfigurationResponse item =>
      DeploymentConfigurationResponseInfrastructureConfigurationUnionAsSingleServerConfigurationResponse(
        item,
      ),
    ThreeTierConfigurationResponse item =>
      DeploymentConfigurationResponseInfrastructureConfigurationUnionAsThreeTierConfigurationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DeploymentConfigurationResponseInfrastructureConfigurationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DeploymentConfigurationResponseInfrastructureConfigurationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['deploymentType']) {
    'SingleServer' =>
      DeploymentConfigurationResponseInfrastructureConfigurationUnionAsSingleServerConfigurationResponse(
        SingleServerConfigurationResponse.fromMap(map),
      ),
    'ThreeTier' =>
      DeploymentConfigurationResponseInfrastructureConfigurationUnionAsThreeTierConfigurationResponse(
        ThreeTierConfigurationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DeploymentConfigurationResponseInfrastructureConfigurationUnion discriminator',
    ),
  };
}

final class const DeploymentConfigurationResponseInfrastructureConfigurationUnionAsSingleServerConfigurationResponse(
  final SingleServerConfigurationResponse value,
) extends DeploymentConfigurationResponseInfrastructureConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'deploymentType': 'SingleServer',
    ...value.toMap(),
  };
}

final class const DeploymentConfigurationResponseInfrastructureConfigurationUnionAsThreeTierConfigurationResponse(
  final ThreeTierConfigurationResponse value,
) extends DeploymentConfigurationResponseInfrastructureConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'deploymentType': 'ThreeTier',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'softwareInstallationType' wire property.
sealed class DeploymentConfigurationResponseSoftwareConfigurationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DeploymentConfigurationResponseSoftwareConfigurationUnion item => item,
    ExternalInstallationSoftwareConfigurationResponse item =>
      DeploymentConfigurationResponseSoftwareConfigurationUnionAsExternalInstallationSoftwareConfigurationResponse(
        item,
      ),
    SAPInstallWithoutOSConfigSoftwareConfigurationResponse item =>
      DeploymentConfigurationResponseSoftwareConfigurationUnionAsSAPInstallWithoutOSConfigSoftwareConfigurationResponse(
        item,
      ),
    ServiceInitiatedSoftwareConfigurationResponse item =>
      DeploymentConfigurationResponseSoftwareConfigurationUnionAsServiceInitiatedSoftwareConfigurationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DeploymentConfigurationResponseSoftwareConfigurationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DeploymentConfigurationResponseSoftwareConfigurationUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['softwareInstallationType']) {
    'External' =>
      DeploymentConfigurationResponseSoftwareConfigurationUnionAsExternalInstallationSoftwareConfigurationResponse(
        ExternalInstallationSoftwareConfigurationResponse.fromMap(map),
      ),
    'SAPInstallWithoutOSConfig' =>
      DeploymentConfigurationResponseSoftwareConfigurationUnionAsSAPInstallWithoutOSConfigSoftwareConfigurationResponse(
        SAPInstallWithoutOSConfigSoftwareConfigurationResponse.fromMap(map),
      ),
    'ServiceInitiated' =>
      DeploymentConfigurationResponseSoftwareConfigurationUnionAsServiceInitiatedSoftwareConfigurationResponse(
        ServiceInitiatedSoftwareConfigurationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DeploymentConfigurationResponseSoftwareConfigurationUnion discriminator',
    ),
  };
}

final class const DeploymentConfigurationResponseSoftwareConfigurationUnionAsExternalInstallationSoftwareConfigurationResponse(
  final ExternalInstallationSoftwareConfigurationResponse value,
) extends DeploymentConfigurationResponseSoftwareConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'softwareInstallationType': 'External',
    ...value.toMap(),
  };
}

final class const DeploymentConfigurationResponseSoftwareConfigurationUnionAsSAPInstallWithoutOSConfigSoftwareConfigurationResponse(
  final SAPInstallWithoutOSConfigSoftwareConfigurationResponse value,
) extends DeploymentConfigurationResponseSoftwareConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'softwareInstallationType': 'SAPInstallWithoutOSConfig',
    ...value.toMap(),
  };
}

final class const DeploymentConfigurationResponseSoftwareConfigurationUnionAsServiceInitiatedSoftwareConfigurationResponse(
  final ServiceInitiatedSoftwareConfigurationResponse value,
) extends DeploymentConfigurationResponseSoftwareConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'softwareInstallationType': 'ServiceInitiated',
    ...value.toMap(),
  };
}
