// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'npm_repository_public_repository.dart';

/// Configuration for a Npm remote repository.
class const NpmRepository({
  /// One of the publicly available Npm repositories supported by Artifact Registry.
  final pulumi.Input<NpmRepositoryPublicRepository?>? publicRepository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicRepository':
          ?pulumi.Input.mapOptionalInputValue<
            NpmRepositoryPublicRepository,
            String
          >(publicRepository, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicRepository: pulumi.decodeEnumOptionalInput(
        map['publicRepository'],
        NpmRepositoryPublicRepository.fromValue,
      ),
    );
  }
}
