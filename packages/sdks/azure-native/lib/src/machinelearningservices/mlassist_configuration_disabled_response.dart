// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Labeling MLAssist configuration definition when MLAssist is disabled
class const MLAssistConfigurationDisabledResponse({
  /// Expected value is 'Disabled'.
  required final pulumi.Input<String> mlAssist,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mlAssist': mlAssist};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mlAssist: pulumi.decodeInput(map['mlAssist'], pulumi.decodeString),
    );
  }
}
