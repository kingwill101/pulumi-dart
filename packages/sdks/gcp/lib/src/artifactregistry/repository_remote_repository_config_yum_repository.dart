// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_remote_repository_config_yum_repository_public_repository.dart';

class const RepositoryRemoteRepositoryConfigYumRepository({
  /// One of the publicly available Yum repositories supported by Artifact Registry.
  /// Structure is documented below.
  final pulumi.Input<
    RepositoryRemoteRepositoryConfigYumRepositoryPublicRepository?
  >?
  publicRepository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicRepository':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryRemoteRepositoryConfigYumRepositoryPublicRepository,
            Map<String, dynamic>
          >(publicRepository, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicRepository: pulumi.decodeOptionalObjectInput(
        map['publicRepository'],
        RepositoryRemoteRepositoryConfigYumRepositoryPublicRepository.fromMap,
      ),
    );
  }
}
