// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The suggestion chip message that allows the user to jump out to the app or website associated with this agent.
class const GoogleCloudDialogflowV2beta1IntentMessageLinkOutSuggestionResponse({
  /// The name of the app or site this chip is linking to.
  required final pulumi.Input<String> destinationName,

  /// The URI of the app or site to open when the user taps the suggestion chip.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'destinationName': destinationName, 'uri': uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationName: pulumi.decodeInput(
        map['destinationName'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
