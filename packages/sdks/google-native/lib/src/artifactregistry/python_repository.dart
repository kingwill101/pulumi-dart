// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'python_repository_public_repository.dart';

/// Configuration for a Python remote repository.
class const PythonRepository({
  /// One of the publicly available Python repositories supported by Artifact Registry.
  final pulumi.Input<PythonRepositoryPublicRepository?>? publicRepository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicRepository':
          ?pulumi.Input.mapOptionalInputValue<
            PythonRepositoryPublicRepository,
            String
          >(publicRepository, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicRepository: pulumi.decodeEnumOptionalInput(
        map['publicRepository'],
        PythonRepositoryPublicRepository.fromValue,
      ),
    );
  }
}
