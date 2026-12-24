// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'py_pi_repository_config.dart';

/// Configuration for dependency repositories
class const RepositoryConfig({
  /// Optional. Configuration for PyPi repository.
  final pulumi.Input<PyPiRepositoryConfig?>? pypiRepositoryConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pypiRepositoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PyPiRepositoryConfig,
            Map<String, dynamic>
          >(pypiRepositoryConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pypiRepositoryConfig: pulumi.decodeOptionalObjectInput(
        map['pypiRepositoryConfig'],
        PyPiRepositoryConfig.fromMap,
      ),
    );
  }
}
