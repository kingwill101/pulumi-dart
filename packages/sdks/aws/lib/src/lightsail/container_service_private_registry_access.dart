// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_service_private_registry_access_ecr_image_puller_role.dart';

class const ContainerServicePrivateRegistryAccess({
  /// Configuration to access private container image repositories, such as Amazon Elastic Container Registry (Amazon ECR) private repositories. See below.
  final pulumi.Input<ContainerServicePrivateRegistryAccessEcrImagePullerRole?>?
  ecrImagePullerRole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ecrImagePullerRole':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerServicePrivateRegistryAccessEcrImagePullerRole,
            Map<String, dynamic>
          >(ecrImagePullerRole, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ecrImagePullerRole: pulumi.decodeOptionalObjectInput(
        map['ecrImagePullerRole'],
        ContainerServicePrivateRegistryAccessEcrImagePullerRole.fromMap,
      ),
    );
  }
}
