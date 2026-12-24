// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maven_repository_public_repository.dart';

/// Configuration for a Maven remote repository.
class const MavenRepository({
  /// One of the publicly available Maven repositories supported by Artifact Registry.
  final pulumi.Input<MavenRepositoryPublicRepository?>? publicRepository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicRepository':
          ?pulumi.Input.mapOptionalInputValue<
            MavenRepositoryPublicRepository,
            String
          >(publicRepository, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicRepository: pulumi.decodeEnumOptionalInput(
        map['publicRepository'],
        MavenRepositoryPublicRepository.fromValue,
      ),
    );
  }
}
