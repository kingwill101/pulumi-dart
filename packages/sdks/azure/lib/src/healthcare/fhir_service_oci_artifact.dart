// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FhirServiceOciArtifact({
  /// A digest of an image within Azure container registry used for export operations of the service instance to narrow the artifacts down.
  final pulumi.Input<String?>? digest,

  /// An image within Azure container registry used for export operations of the service instance.
  final pulumi.Input<String?>? imageName,

  /// An Azure container registry used for export operations of the service instance.
  required final pulumi.Input<String> loginServer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'digest': ?digest,
      'imageName': ?imageName,
      'loginServer': loginServer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      digest: pulumi.decodeOptionalInput(map['digest'], pulumi.decodeString),
      imageName: pulumi.decodeOptionalInput(
        map['imageName'],
        pulumi.decodeString,
      ),
      loginServer: pulumi.decodeInput(map['loginServer'], pulumi.decodeString),
    );
  }
}
