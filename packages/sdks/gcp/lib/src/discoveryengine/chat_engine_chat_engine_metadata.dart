// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChatEngineChatEngineMetadata({
  /// (Output)
  /// The resource name of a Dialogflow agent, that this Chat Engine refers to.
  final pulumi.Input<String?>? dialogflowAgent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dialogflowAgent': ?dialogflowAgent};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dialogflowAgent: pulumi.decodeOptionalInput(
        map['dialogflowAgent'],
        pulumi.decodeString,
      ),
    );
  }
}
