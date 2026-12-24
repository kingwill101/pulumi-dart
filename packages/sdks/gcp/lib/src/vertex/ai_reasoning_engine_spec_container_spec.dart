// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineSpecContainerSpec({
  /// The Artifact Registry Docker image URI (e.g.,
  /// `us-central1-docker.pkg.dev/my-project/my-repo/my-image:tag`) of the
  /// container image that is to be run on each worker replica.
  required final pulumi.Input<String> imageUri,

  /// Optional. The port that the container listens on for incoming requests. If not specified, defaults to 8080.
  final pulumi.Input<int?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'imageUri': imageUri, 'port': ?port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageUri: pulumi.decodeInput(map['imageUri'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
    );
  }
}
