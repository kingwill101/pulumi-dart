// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_remote_repository_config_apt_repository_public_repository.dart';

class const RepositoryRemoteRepositoryConfigAptRepository({
  /// One of the publicly available Apt repositories supported by Artifact Registry.
  /// Structure is documented below.
  final pulumi.Input<
    RepositoryRemoteRepositoryConfigAptRepositoryPublicRepository?
  >?
  publicRepository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicRepository':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryRemoteRepositoryConfigAptRepositoryPublicRepository,
            Map<String, dynamic>
          >(publicRepository, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicRepository: pulumi.decodeOptionalObjectInput(
        map['publicRepository'],
        RepositoryRemoteRepositoryConfigAptRepositoryPublicRepository.fromMap,
      ),
    );
  }
}
