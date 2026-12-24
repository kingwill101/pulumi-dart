// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A Dialogflow source of conversation data.
class const GoogleCloudContactcenterinsightsV1DialogflowSource({
  /// Cloud Storage URI that points to a file that contains the conversation audio.
  final pulumi.Input<String?>? audioUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'audioUri': ?audioUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioUri: pulumi.decodeOptionalInput(
        map['audioUri'],
        pulumi.decodeString,
      ),
    );
  }
}
