import 'package:pulumi/pulumi.dart' as pulumi;

import 'external_installation_software_configuration_response.dart';
import 'os_sap_configuration_response.dart';
import 'sapinstall_without_osconfig_software_configuration_response.dart';
import 'service_initiated_software_configuration_response.dart';
import 'single_server_configuration_response.dart';
import 'three_tier_configuration_response.dart';

/// Deployment along with OS Configuration.
class const DeploymentWithOSConfigurationResponse({
  /// The geo-location where the SAP system is to be created.
  final pulumi.Input<String?>? appLocation,

  /// The configuration Type.
  /// Expected value is 'DeploymentWithOSConfig'.
  required final pulumi.Input<String> configurationType,

  /// The infrastructure configuration.
  final pulumi.Input<dynamic>? infrastructureConfiguration,

  /// The OS and SAP configuration.
  final pulumi.Input<OsSapConfigurationResponse?>? osSapConfiguration,

  /// The software configuration.
  final pulumi.Input<dynamic>? softwareConfiguration,
}) {
  /// Typed view of [infrastructureConfiguration].
  pulumi.Output<
    DeploymentWithOSConfigurationResponseInfrastructureConfigurationUnion?
  >?
  get infrastructureConfigurationValue => switch (infrastructureConfiguration) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        DeploymentWithOSConfigurationResponseInfrastructureConfigurationUnion?
      >(
        input,
        (value) => value == null
            ? null
            : DeploymentWithOSConfigurationResponseInfrastructureConfigurationUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [softwareConfiguration].
  pulumi.Output<
    DeploymentWithOSConfigurationResponseSoftwareConfigurationUnion?
  >?
  get softwareConfigurationValue => switch (softwareConfiguration) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        DeploymentWithOSConfigurationResponseSoftwareConfigurationUnion?
      >(
        input,
        (value) => value == null
            ? null
            : DeploymentWithOSConfigurationResponseSoftwareConfigurationUnion.fromValue(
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
            OsSapConfigurationResponse,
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
        OsSapConfigurationResponse.fromMap,
      ),
      softwareConfiguration: pulumi.decodeOptionalInput(
        map['softwareConfiguration'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'deploymentType' wire property.
sealed class DeploymentWithOSConfigurationResponseInfrastructureConfigurationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DeploymentWithOSConfigurationResponseInfrastructureConfigurationUnion
    item =>
      item,
    SingleServerConfigurationResponse item =>
      DeploymentWithOSConfigurationResponseInfrastructureConfigurationUnionAsSingleServerConfigurationResponse(
        item,
      ),
    ThreeTierConfigurationResponse item =>
      DeploymentWithOSConfigurationResponseInfrastructureConfigurationUnionAsThreeTierConfigurationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DeploymentWithOSConfigurationResponseInfrastructureConfigurationUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid DeploymentWithOSConfigurationResponseInfrastructureConfigurationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['deploymentType']) {
    'SingleServer' =>
      DeploymentWithOSConfigurationResponseInfrastructureConfigurationUnionAsSingleServerConfigurationResponse(
        SingleServerConfigurationResponse.fromMap(map),
      ),
    'ThreeTier' =>
      DeploymentWithOSConfigurationResponseInfrastructureConfigurationUnionAsThreeTierConfigurationResponse(
        ThreeTierConfigurationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DeploymentWithOSConfigurationResponseInfrastructureConfigurationUnion discriminator',
    ),
  };
}

final class const DeploymentWithOSConfigurationResponseInfrastructureConfigurationUnionAsSingleServerConfigurationResponse(
  final SingleServerConfigurationResponse value,
) extends
    DeploymentWithOSConfigurationResponseInfrastructureConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'deploymentType': 'SingleServer',
    ...value.toMap(),
  };
}

final class const DeploymentWithOSConfigurationResponseInfrastructureConfigurationUnionAsThreeTierConfigurationResponse(
  final ThreeTierConfigurationResponse value,
) extends
    DeploymentWithOSConfigurationResponseInfrastructureConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'deploymentType': 'ThreeTier',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'softwareInstallationType' wire property.
sealed class DeploymentWithOSConfigurationResponseSoftwareConfigurationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DeploymentWithOSConfigurationResponseSoftwareConfigurationUnion item =>
      item,
    ExternalInstallationSoftwareConfigurationResponse item =>
      DeploymentWithOSConfigurationResponseSoftwareConfigurationUnionAsExternalInstallationSoftwareConfigurationResponse(
        item,
      ),
    SAPInstallWithoutOSConfigSoftwareConfigurationResponse item =>
      DeploymentWithOSConfigurationResponseSoftwareConfigurationUnionAsSAPInstallWithoutOSConfigSoftwareConfigurationResponse(
        item,
      ),
    ServiceInitiatedSoftwareConfigurationResponse item =>
      DeploymentWithOSConfigurationResponseSoftwareConfigurationUnionAsServiceInitiatedSoftwareConfigurationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DeploymentWithOSConfigurationResponseSoftwareConfigurationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DeploymentWithOSConfigurationResponseSoftwareConfigurationUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['softwareInstallationType']) {
    'External' =>
      DeploymentWithOSConfigurationResponseSoftwareConfigurationUnionAsExternalInstallationSoftwareConfigurationResponse(
        ExternalInstallationSoftwareConfigurationResponse.fromMap(map),
      ),
    'SAPInstallWithoutOSConfig' =>
      DeploymentWithOSConfigurationResponseSoftwareConfigurationUnionAsSAPInstallWithoutOSConfigSoftwareConfigurationResponse(
        SAPInstallWithoutOSConfigSoftwareConfigurationResponse.fromMap(map),
      ),
    'ServiceInitiated' =>
      DeploymentWithOSConfigurationResponseSoftwareConfigurationUnionAsServiceInitiatedSoftwareConfigurationResponse(
        ServiceInitiatedSoftwareConfigurationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DeploymentWithOSConfigurationResponseSoftwareConfigurationUnion discriminator',
    ),
  };
}

final class const DeploymentWithOSConfigurationResponseSoftwareConfigurationUnionAsExternalInstallationSoftwareConfigurationResponse(
  final ExternalInstallationSoftwareConfigurationResponse value,
) extends DeploymentWithOSConfigurationResponseSoftwareConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'softwareInstallationType': 'External',
    ...value.toMap(),
  };
}

final class const DeploymentWithOSConfigurationResponseSoftwareConfigurationUnionAsSAPInstallWithoutOSConfigSoftwareConfigurationResponse(
  final SAPInstallWithoutOSConfigSoftwareConfigurationResponse value,
) extends DeploymentWithOSConfigurationResponseSoftwareConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'softwareInstallationType': 'SAPInstallWithoutOSConfig',
    ...value.toMap(),
  };
}

final class const DeploymentWithOSConfigurationResponseSoftwareConfigurationUnionAsServiceInitiatedSoftwareConfigurationResponse(
  final ServiceInitiatedSoftwareConfigurationResponse value,
) extends DeploymentWithOSConfigurationResponseSoftwareConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'softwareInstallationType': 'ServiceInitiated',
    ...value.toMap(),
  };
}
