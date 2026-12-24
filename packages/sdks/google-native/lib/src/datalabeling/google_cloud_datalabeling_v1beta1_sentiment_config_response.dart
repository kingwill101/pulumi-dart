// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Config for setting up sentiments.
class const GoogleCloudDatalabelingV1beta1SentimentConfigResponse({
  /// If set to true, contributors will have the option to select sentiment of the label they selected, to mark it as negative or positive label. Default is false.
  required final pulumi.Input<bool> enableLabelSentimentSelection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableLabelSentimentSelection': enableLabelSentimentSelection,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableLabelSentimentSelection: pulumi.decodeInput(
        map['enableLabelSentimentSelection'],
        pulumi.decodeBool,
      ),
    );
  }
}
