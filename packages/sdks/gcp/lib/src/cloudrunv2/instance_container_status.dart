// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceContainerStatus({
  /// (Output)
  /// ImageDigest holds the resolved digest for the image specified and resolved during the creation of Revision. This field holds the digest value regardless of whether a tag or digest was originally specified in the Container object.
  final pulumi.Input<String?>? imageDigest,

  /// Name of the Instance.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'imageDigest': ?imageDigest, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageDigest: pulumi.decodeOptionalInput(
        map['imageDigest'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
