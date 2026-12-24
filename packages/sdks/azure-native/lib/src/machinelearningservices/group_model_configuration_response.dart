// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model configuration options.
class const GroupModelConfigurationResponse({
  /// The URI path to the model.
  final pulumi.Input<String?>? modelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'modelId': ?modelId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modelId: pulumi.decodeOptionalInput(map['modelId'], pulumi.decodeString),
    );
  }
}
