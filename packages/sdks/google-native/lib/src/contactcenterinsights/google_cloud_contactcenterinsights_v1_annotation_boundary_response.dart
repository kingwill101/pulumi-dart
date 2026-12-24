// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A point in a conversation that marks the start or the end of an annotation.
class const GoogleCloudContactcenterinsightsV1AnnotationBoundaryResponse({
  /// The index in the sequence of transcribed pieces of the conversation where the boundary is located. This index starts at zero.
  required final pulumi.Input<int> transcriptIndex,

  /// The word index of this boundary with respect to the first word in the transcript piece. This index starts at zero.
  required final pulumi.Input<int> wordIndex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'transcriptIndex': transcriptIndex,
      'wordIndex': wordIndex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      transcriptIndex: pulumi.decodeInput(
        map['transcriptIndex'],
        pulumi.decodeInt,
      ),
      wordIndex: pulumi.decodeInput(map['wordIndex'], pulumi.decodeInt),
    );
  }
}
