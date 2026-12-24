// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ModelSettingsResponse({
  /// The unique model identifier that this ServerlessEndpoint should provision.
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
