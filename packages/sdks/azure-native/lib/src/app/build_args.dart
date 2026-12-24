// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_configuration.dart';
import 'container_registry_with_custom_image.dart';

/// {@template pulumi_app_build_args_doc}
/// The set of arguments for Build.
/// {@endtemplate}
/// {@macro pulumi_app_build_args_doc}
class const BuildArgs({
  /// The name of a build.
  final pulumi.Input<String?>? buildName,

  /// The name of the builder.
  required final pulumi.Input<String> builderName,

  /// Configuration of the build.
  final pulumi.Input<BuildConfiguration?>? configuration,

  /// Container registry that the final image will be uploaded to.
  final pulumi.Input<ContainerRegistryWithCustomImage?>?
  destinationContainerRegistry,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildName': ?buildName,
      'builderName': builderName,
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            BuildConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'destinationContainerRegistry':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerRegistryWithCustomImage,
            Map<String, dynamic>
          >(destinationContainerRegistry, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildName: pulumi.decodeOptionalInput(
        map['buildName'],
        pulumi.decodeString,
      ),
      builderName: pulumi.decodeInput(map['builderName'], pulumi.decodeString),
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        BuildConfiguration.fromMap,
      ),
      destinationContainerRegistry: pulumi.decodeOptionalObjectInput(
        map['destinationContainerRegistry'],
        ContainerRegistryWithCustomImage.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
