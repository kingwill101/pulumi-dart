// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionContentPolicyInspectConfigCustomInfoTypeFileLabelInfoTypeSensitivityLabel({
  /// The GUID of the sensitivity label.
  required final pulumi.Input<String> guid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'guid': guid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(guid: pulumi.decodeInput(map['guid'], pulumi.decodeString));
  }
}
