// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Google Cloud Build information.
class const BuildInfoResponse({
  /// The Google Cloud Build id. Example: "f966068f-08b2-42c8-bdfe-74137dff2bf9"
  required final pulumi.Input<String> cloudBuildId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cloudBuildId': cloudBuildId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudBuildId: pulumi.decodeInput(
        map['cloudBuildId'],
        pulumi.decodeString,
      ),
    );
  }
}
