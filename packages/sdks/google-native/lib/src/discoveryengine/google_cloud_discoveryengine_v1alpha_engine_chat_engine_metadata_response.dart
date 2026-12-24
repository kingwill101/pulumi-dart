// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional information of a Chat Engine. Fields in this message are output only.
class const GoogleCloudDiscoveryengineV1alphaEngineChatEngineMetadataResponse({
  /// The resource name of a Dialogflow agent, that this Chat Engine refers to. Format: `projects//locations//agents/`.
  required final pulumi.Input<String> dialogflowAgent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dialogflowAgent': dialogflowAgent};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dialogflowAgent: pulumi.decodeInput(
        map['dialogflowAgent'],
        pulumi.decodeString,
      ),
    );
  }
}
