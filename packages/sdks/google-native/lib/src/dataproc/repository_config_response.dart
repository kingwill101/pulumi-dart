// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'py_pi_repository_config_response.dart';

/// Configuration for dependency repositories
class const RepositoryConfigResponse({
  /// Optional. Configuration for PyPi repository.
  required final pulumi.Input<PyPiRepositoryConfigResponse>
  pypiRepositoryConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pypiRepositoryConfig':
          pulumi.Input.mapInputValue<
            PyPiRepositoryConfigResponse,
            Map<String, dynamic>
          >(pypiRepositoryConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pypiRepositoryConfig: pulumi.decodeObjectInput(
        map['pypiRepositoryConfig'],
        PyPiRepositoryConfigResponse.fromMap,
      ),
    );
  }
}
