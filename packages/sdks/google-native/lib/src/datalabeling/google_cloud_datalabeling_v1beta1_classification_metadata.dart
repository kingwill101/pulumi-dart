// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata for classification annotations.
class const GoogleCloudDatalabelingV1beta1ClassificationMetadata({
  /// Whether the classification task is multi-label or not.
  final pulumi.Input<bool?>? isMultiLabel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'isMultiLabel': ?isMultiLabel};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isMultiLabel: pulumi.decodeOptionalInput(
        map['isMultiLabel'],
        pulumi.decodeBool,
      ),
    );
  }
}
