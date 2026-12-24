// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_source_configuration_authentication_configuration.dart';
import 'service_source_configuration_code_repository.dart';
import 'service_source_configuration_image_repository.dart';

class const ServiceSourceConfiguration({
  /// Configuration for resources needed to authenticate access to some source repositories. See `authenticationConfiguration` below.
  final pulumi.Input<ServiceSourceConfigurationAuthenticationConfiguration?>?
  authenticationConfiguration,

  /// Whether continuous integration from the source repository is enabled for the App Runner service. If set to `true`, each repository change (source code commit or new image version) starts a deployment. Defaults to `true`.
  final pulumi.Input<bool?>? autoDeploymentsEnabled,

  /// Description of a source code repository. See `codeRepository` below.
  final pulumi.Input<ServiceSourceConfigurationCodeRepository?>? codeRepository,

  /// Description of a source image repository. See `imageRepository` below.
  final pulumi.Input<ServiceSourceConfigurationImageRepository?>?
  imageRepository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceSourceConfigurationAuthenticationConfiguration,
            Map<String, dynamic>
          >(authenticationConfiguration, (value) => value.toMap()),
      'autoDeploymentsEnabled': ?autoDeploymentsEnabled,
      'codeRepository':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceSourceConfigurationCodeRepository,
            Map<String, dynamic>
          >(codeRepository, (value) => value.toMap()),
      'imageRepository':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceSourceConfigurationImageRepository,
            Map<String, dynamic>
          >(imageRepository, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationConfiguration: pulumi.decodeOptionalObjectInput(
        map['authenticationConfiguration'],
        ServiceSourceConfigurationAuthenticationConfiguration.fromMap,
      ),
      autoDeploymentsEnabled: pulumi.decodeOptionalInput(
        map['autoDeploymentsEnabled'],
        pulumi.decodeBool,
      ),
      codeRepository: pulumi.decodeOptionalObjectInput(
        map['codeRepository'],
        ServiceSourceConfigurationCodeRepository.fromMap,
      ),
      imageRepository: pulumi.decodeOptionalObjectInput(
        map['imageRepository'],
        ServiceSourceConfigurationImageRepository.fromMap,
      ),
    );
  }
}
