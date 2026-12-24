// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_repository_remote_repository_config_apt_repository_public_repository.dart';

class const GetRepositoryRemoteRepositoryConfigAptRepository({
  /// One of the publicly available Apt repositories supported by Artifact Registry.
  required final pulumi.Input<
    List<GetRepositoryRemoteRepositoryConfigAptRepositoryPublicRepository>
  >
  publicRepositories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicRepositories':
          pulumi.Input.mapInputValue<
            List<
              GetRepositoryRemoteRepositoryConfigAptRepositoryPublicRepository
            >,
            List<Map<String, dynamic>>
          >(
            publicRepositories,
            (value) =>
                pulumi.Input.encodeList<
                  GetRepositoryRemoteRepositoryConfigAptRepositoryPublicRepository,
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
          GetRepositoryRemoteRepositoryConfigAptRepositoryPublicRepository
              .fromMap,
        ),
      ),
    );
  }
}
