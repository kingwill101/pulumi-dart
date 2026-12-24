// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_registry_basic_credentials_response.dart';

/// Container registry resource payload.
class const ContainerRegistryPropertiesResponse({
  /// The credentials of the container registry resource.
  required final pulumi.Input<ContainerRegistryBasicCredentialsResponse>
  credentials,

  /// State of the Container Registry.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentials':
          pulumi.Input.mapInputValue<
            ContainerRegistryBasicCredentialsResponse,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentials: pulumi.decodeObjectInput(
        map['credentials'],
        ContainerRegistryBasicCredentialsResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
