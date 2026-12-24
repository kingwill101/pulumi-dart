// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for a Python remote repository.
class const PythonRepositoryResponse({
  /// One of the publicly available Python repositories supported by Artifact Registry.
  required final pulumi.Input<String> publicRepository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'publicRepository': publicRepository};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicRepository: pulumi.decodeInput(
        map['publicRepository'],
        pulumi.decodeString,
      ),
    );
  }
}
