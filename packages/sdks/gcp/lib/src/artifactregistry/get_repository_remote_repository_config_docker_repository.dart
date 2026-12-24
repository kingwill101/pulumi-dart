// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_repository_remote_repository_config_docker_repository_custom_repository.dart';

class const GetRepositoryRemoteRepositoryConfigDockerRepository({
  /// [Deprecated, please use commonRepository instead] Settings for a remote repository with a custom uri.
  required final pulumi.Input<
    List<GetRepositoryRemoteRepositoryConfigDockerRepositoryCustomRepository>
  >
  customRepositories,

  /// Address of the remote repository. Possible values: ["DOCKER_HUB"]
  required final pulumi.Input<String> publicRepository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customRepositories':
          pulumi.Input.mapInputValue<
            List<
              GetRepositoryRemoteRepositoryConfigDockerRepositoryCustomRepository
            >,
            List<Map<String, dynamic>>
          >(
            customRepositories,
            (value) =>
                pulumi.Input.encodeList<
                  GetRepositoryRemoteRepositoryConfigDockerRepositoryCustomRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicRepository': publicRepository,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customRepositories: pulumi.decodeInput(
        map['customRepositories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryRemoteRepositoryConfigDockerRepositoryCustomRepository
              .fromMap,
        ),
      ),
      publicRepository: pulumi.decodeInput(
        map['publicRepository'],
        pulumi.decodeString,
      ),
    );
  }
}
