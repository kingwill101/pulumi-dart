// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a name-pair value for a single label.
class const EndpointMatcherMetadataLabelMatcherMetadataLabelsResponse({
  /// Label name presented as key in xDS Node Metadata.
  required final pulumi.Input<String> labelName,

  /// Label value presented as value corresponding to the above key, in xDS Node Metadata.
  required final pulumi.Input<String> labelValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labelName': labelName, 'labelValue': labelValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelName: pulumi.decodeInput(map['labelName'], pulumi.decodeString),
      labelValue: pulumi.decodeInput(map['labelValue'], pulumi.decodeString),
    );
  }
}
