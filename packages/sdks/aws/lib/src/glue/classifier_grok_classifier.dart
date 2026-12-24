// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClassifierGrokClassifier({
  /// Identifier of the data format that the classifier matches, such as Twitter, JSON, Omniture logs, Amazon CloudWatch Logs, and so on.
  required final pulumi.Input<String> classification,

  /// Custom grok patterns used by this classifier.
  final pulumi.Input<String?>? customPatterns,

  /// Grok pattern used by this classifier.
  required final pulumi.Input<String> grokPattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classification': classification,
      'customPatterns': ?customPatterns,
      'grokPattern': grokPattern,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classification: pulumi.decodeInput(
        map['classification'],
        pulumi.decodeString,
      ),
      customPatterns: pulumi.decodeOptionalInput(
        map['customPatterns'],
        pulumi.decodeString,
      ),
      grokPattern: pulumi.decodeInput(map['grokPattern'], pulumi.decodeString),
    );
  }
}
