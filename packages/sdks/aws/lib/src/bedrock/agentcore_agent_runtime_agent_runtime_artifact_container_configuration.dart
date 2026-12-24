// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreAgentRuntimeAgentRuntimeArtifactContainerConfiguration({
  /// URI of the container image in Amazon ECR.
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
