// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_source_configuration_image_repository_image_configuration.dart';

class const ServiceSourceConfigurationImageRepository({
  /// Configuration for running the identified image. See `imageConfiguration` below.
  final pulumi.Input<
    ServiceSourceConfigurationImageRepositoryImageConfiguration?
  >?
  imageConfiguration,

  /// Identifier of an image. For an image in Amazon Elastic Container Registry (Amazon ECR), this is an image name. For the image name format, see Pulling an image in the Amazon ECR User Guide.
  required final pulumi.Input<String> imageIdentifier,

  /// Type of the image repository. This reflects the repository provider and whether the repository is private or public. Valid values: `ECR`, `ECR_PUBLIC`.
  required final pulumi.Input<String> imageRepositoryType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceSourceConfigurationImageRepositoryImageConfiguration,
            Map<String, dynamic>
          >(imageConfiguration, (value) => value.toMap()),
      'imageIdentifier': imageIdentifier,
      'imageRepositoryType': imageRepositoryType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageConfiguration: pulumi.decodeOptionalObjectInput(
        map['imageConfiguration'],
        ServiceSourceConfigurationImageRepositoryImageConfiguration.fromMap,
      ),
      imageIdentifier: pulumi.decodeInput(
        map['imageIdentifier'],
        pulumi.decodeString,
      ),
      imageRepositoryType: pulumi.decodeInput(
        map['imageRepositoryType'],
        pulumi.decodeString,
      ),
    );
  }
}
