// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConversationProfileAutomatedAgentConfig({
  /// ID of the Dialogflow agent environment to use.
  /// Expects the format "projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/agent/environments/&lt;EnvironmentID&gt;"
  required final pulumi.Input<String> agent,

  /// Configure lifetime of the Dialogflow session.
  final pulumi.Input<String?>? sessionTtl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'agent': agent, 'sessionTtl': ?sessionTtl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agent: pulumi.decodeInput(map['agent'], pulumi.decodeString),
      sessionTtl: pulumi.decodeOptionalInput(
        map['sessionTtl'],
        pulumi.decodeString,
      ),
    );
  }
}
