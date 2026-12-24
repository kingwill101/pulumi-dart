// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The description of differences between original and replayed agent output.
class const GoogleCloudDialogflowCxV3beta1TestRunDifferenceResponse({
  /// A human readable description of the diff, showing the actual output vs expected output.
  required final pulumi.Input<String> description,

  /// The type of diff.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': description, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
