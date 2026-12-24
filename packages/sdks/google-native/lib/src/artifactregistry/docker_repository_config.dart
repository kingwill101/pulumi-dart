// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DockerRepositoryConfig is docker related repository details. Provides additional configuration details for repositories of the docker format type.
class const DockerRepositoryConfig({
  /// The repository which enabled this flag prevents all tags from being modified, moved or deleted. This does not prevent tags from being created.
  final pulumi.Input<bool?>? immutableTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'immutableTags': ?immutableTags};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      immutableTags: pulumi.decodeOptionalInput(
        map['immutableTags'],
        pulumi.decodeBool,
      ),
    );
  }
}
