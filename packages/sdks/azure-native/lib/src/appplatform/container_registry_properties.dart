// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_registry_basic_credentials.dart';

/// Container registry resource payload.
class const ContainerRegistryProperties({
  /// The credentials of the container registry resource.
  required final pulumi.Input<ContainerRegistryBasicCredentials> credentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentials':
          pulumi.Input.mapInputValue<
            ContainerRegistryBasicCredentials,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentials: pulumi.decodeObjectInput(
        map['credentials'],
        ContainerRegistryBasicCredentials.fromMap,
      ),
    );
  }
}
