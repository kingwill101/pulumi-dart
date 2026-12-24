// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DockerImagePlatformResponse({
  /// The OS type the Environment.
  final pulumi.Input<String?>? operatingSystemType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'operatingSystemType': ?operatingSystemType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operatingSystemType: pulumi.decodeOptionalInput(
        map['operatingSystemType'],
        pulumi.decodeString,
      ),
    );
  }
}
