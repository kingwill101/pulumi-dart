// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'docker_repository_public_repository.dart';

/// Configuration for a Docker remote repository.
class const DockerRepository({
  /// One of the publicly available Docker repositories supported by Artifact Registry.
  final pulumi.Input<DockerRepositoryPublicRepository?>? publicRepository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicRepository':
          ?pulumi.Input.mapOptionalInputValue<
            DockerRepositoryPublicRepository,
            String
          >(publicRepository, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicRepository: pulumi.decodeEnumOptionalInput(
        map['publicRepository'],
        DockerRepositoryPublicRepository.fromValue,
      ),
    );
  }
}
