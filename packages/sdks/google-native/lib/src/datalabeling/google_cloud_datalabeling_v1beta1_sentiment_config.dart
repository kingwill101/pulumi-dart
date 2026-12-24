// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Config for setting up sentiments.
class const GoogleCloudDatalabelingV1beta1SentimentConfig({
  /// If set to true, contributors will have the option to select sentiment of the label they selected, to mark it as negative or positive label. Default is false.
  final pulumi.Input<bool?>? enableLabelSentimentSelection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableLabelSentimentSelection': ?enableLabelSentimentSelection,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableLabelSentimentSelection: pulumi.decodeOptionalInput(
        map['enableLabelSentimentSelection'],
        pulumi.decodeBool,
      ),
    );
  }
}
