// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'model_primary_container_image_config_repository_auth_config.dart';

class const ModelPrimaryContainerImageConfig({
  /// Whether the model container is in Amazon ECR or a private Docker registry accessible from your VPC. Allowed values are: `Platform` and `Vpc`.
  required final pulumi.Input<String> repositoryAccessMode,

  /// Specifies an authentication configuration for the private docker registry where your model image is hosted. Specify a value for this property only if you specified `Vpc` as the value for the RepositoryAccessMode field, and the private Docker registry where the model image is hosted requires authentication. see Repository Auth Config.
  final pulumi.Input<ModelPrimaryContainerImageConfigRepositoryAuthConfig?>?
  repositoryAuthConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'repositoryAccessMode': repositoryAccessMode,
      'repositoryAuthConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ModelPrimaryContainerImageConfigRepositoryAuthConfig,
            Map<String, dynamic>
          >(repositoryAuthConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      repositoryAccessMode: pulumi.decodeInput(
        map['repositoryAccessMode'],
        pulumi.decodeString,
      ),
      repositoryAuthConfig: pulumi.decodeOptionalObjectInput(
        map['repositoryAuthConfig'],
        ModelPrimaryContainerImageConfigRepositoryAuthConfig.fromMap,
      ),
    );
  }
}
