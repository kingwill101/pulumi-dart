// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A Cloud Storage source of conversation data.
class const GoogleCloudContactcenterinsightsV1GcsSourceResponse({
  /// Cloud Storage URI that points to a file that contains the conversation audio.
  required final pulumi.Input<String> audioUri,

  /// Immutable. Cloud Storage URI that points to a file that contains the conversation transcript.
  required final pulumi.Input<String> transcriptUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioUri': audioUri,
      'transcriptUri': transcriptUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioUri: pulumi.decodeInput(map['audioUri'], pulumi.decodeString),
      transcriptUri: pulumi.decodeInput(
        map['transcriptUri'],
        pulumi.decodeString,
      ),
    );
  }
}
