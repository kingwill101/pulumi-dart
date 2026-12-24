// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_repository_remote_repository_config_yum_repository_public_repository.dart';

class const GetRepositoryRemoteRepositoryConfigYumRepository({
  /// One of the publicly available Yum repositories supported by Artifact Registry.
  required final pulumi.Input<
    List<GetRepositoryRemoteRepositoryConfigYumRepositoryPublicRepository>
  >
  publicRepositories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicRepositories':
          pulumi.Input.mapInputValue<
            List<
              GetRepositoryRemoteRepositoryConfigYumRepositoryPublicRepository
            >,
            List<Map<String, dynamic>>
          >(
            publicRepositories,
            (value) =>
                pulumi.Input.encodeList<
                  GetRepositoryRemoteRepositoryConfigYumRepositoryPublicRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicRepositories: pulumi.decodeInput(
        map['publicRepositories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryRemoteRepositoryConfigYumRepositoryPublicRepository
              .fromMap,
        ),
      ),
    );
  }
}
