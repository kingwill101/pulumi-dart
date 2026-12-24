// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A Cloud Storage source of conversation data.
class const GoogleCloudContactcenterinsightsV1GcsSource({
  /// Cloud Storage URI that points to a file that contains the conversation audio.
  final pulumi.Input<String?>? audioUri,

  /// Immutable. Cloud Storage URI that points to a file that contains the conversation transcript.
  final pulumi.Input<String?>? transcriptUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioUri': ?audioUri,
      'transcriptUri': ?transcriptUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioUri: pulumi.decodeOptionalInput(
        map['audioUri'],
        pulumi.decodeString,
      ),
      transcriptUri: pulumi.decodeOptionalInput(
        map['transcriptUri'],
        pulumi.decodeString,
      ),
    );
  }
}
