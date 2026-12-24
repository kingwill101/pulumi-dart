// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TargetCustomTarget({
  /// Required. The name of the CustomTargetType. Format must be `projects/{project}/locations/{location}/customTargetTypes/{custom_target_type}`.
  required final pulumi.Input<String> customTargetType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'customTargetType': customTargetType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customTargetType: pulumi.decodeInput(
        map['customTargetType'],
        pulumi.decodeString,
      ),
    );
  }
}
