// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spring_cloud_configuration_service_repository.dart';

/// {@template pulumi_appplatform_spring_cloud_configuration_service_spring_cloud_configuration_service_args_doc}
/// The set of arguments for SpringCloudConfigurationService.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_configuration_service_spring_cloud_configuration_service_args_doc}
class const SpringCloudConfigurationServiceArgs({
  /// The generation of the Spring Cloud Configuration Service. Possible values are `Gen1` and `Gen2`.
  final pulumi.Input<String?>? generation,

  /// The name which should be used for this Spring Cloud Configuration Service. The only possible value is `default`. Changing this forces a new Spring Cloud Configuration Service to be created.
  final pulumi.Input<String?>? name,

  /// Specifies how often to check repository updates. Minimum value is 0.
  final pulumi.Input<int?>? refreshIntervalInSeconds,

  /// One or more `repository` blocks as defined below.
  final pulumi.Input<List<SpringCloudConfigurationServiceRepository>?>?
  repositories,

  /// The ID of the Spring Cloud Service. Changing this forces a new Spring Cloud Configuration Service to be created.
  required final pulumi.Input<String> springCloudServiceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'generation': ?generation,
      'name': ?name,
      'refreshIntervalInSeconds': ?refreshIntervalInSeconds,
      'repositories':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpringCloudConfigurationServiceRepository>,
            List<Map<String, dynamic>>
          >(
            repositories,
            (value) =>
                pulumi.Input.encodeList<
                  SpringCloudConfigurationServiceRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'springCloudServiceId': springCloudServiceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      generation: pulumi.decodeOptionalInput(
        map['generation'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      refreshIntervalInSeconds: pulumi.decodeOptionalInput(
        map['refreshIntervalInSeconds'],
        pulumi.decodeInt,
      ),
      repositories: pulumi.decodeOptionalInput(
        map['repositories'],
        (value) => pulumi.decodeObjectList(
          value,
          SpringCloudConfigurationServiceRepository.fromMap,
        ),
      ),
      springCloudServiceId: pulumi.decodeInput(
        map['springCloudServiceId'],
        pulumi.decodeString,
      ),
    );
  }
}
