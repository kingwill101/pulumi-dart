// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_remote_repository_config_npm_repository_custom_repository.dart';

class const RepositoryRemoteRepositoryConfigNpmRepository({
  /// [Deprecated, please use commonRepository instead] Settings for a remote repository with a custom uri.
  /// Structure is documented below.
  final pulumi.Input<
    RepositoryRemoteRepositoryConfigNpmRepositoryCustomRepository?
  >?
  customRepository,

  /// Address of the remote repository.
  /// Possible values are: `NPMJS`.
  final pulumi.Input<String?>? publicRepository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customRepository':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryRemoteRepositoryConfigNpmRepositoryCustomRepository,
            Map<String, dynamic>
          >(customRepository, (value) => value.toMap()),
      'publicRepository': ?publicRepository,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customRepository: pulumi.decodeOptionalObjectInput(
        map['customRepository'],
        RepositoryRemoteRepositoryConfigNpmRepositoryCustomRepository.fromMap,
      ),
      publicRepository: pulumi.decodeOptionalInput(
        map['publicRepository'],
        pulumi.decodeString,
      ),
    );
  }
}
