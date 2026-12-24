// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RepositoryRemoteRepositoryConfigDockerRepositoryCustomRepository({
  /// Specific uri to the registry, e.g. `"https://pypi.io"`
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'uri': ?uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
