// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_repository_remote_repository_config_npm_repository_custom_repository.dart';

class const GetRepositoryRemoteRepositoryConfigNpmRepository({
  /// [Deprecated, please use commonRepository instead] Settings for a remote repository with a custom uri.
  required final pulumi.Input<
    List<GetRepositoryRemoteRepositoryConfigNpmRepositoryCustomRepository>
  >
  customRepositories,

  /// Address of the remote repository. Possible values: ["NPMJS"]
  required final pulumi.Input<String> publicRepository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customRepositories':
          pulumi.Input.mapInputValue<
            List<
              GetRepositoryRemoteRepositoryConfigNpmRepositoryCustomRepository
            >,
            List<Map<String, dynamic>>
          >(
            customRepositories,
            (value) =>
                pulumi.Input.encodeList<
                  GetRepositoryRemoteRepositoryConfigNpmRepositoryCustomRepository,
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
          GetRepositoryRemoteRepositoryConfigNpmRepositoryCustomRepository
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
