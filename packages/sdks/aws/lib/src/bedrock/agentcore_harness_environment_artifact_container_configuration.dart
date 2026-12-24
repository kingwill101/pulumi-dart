// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreHarnessEnvironmentArtifactContainerConfiguration({
  /// URI of the container image.
  required final pulumi.Input<String> containerUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'containerUri': containerUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerUri: pulumi.decodeInput(
        map['containerUri'],
        pulumi.decodeString,
      ),
    );
  }
}
