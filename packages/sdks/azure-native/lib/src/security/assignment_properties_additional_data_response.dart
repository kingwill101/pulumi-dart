// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional data about the assignment
class const AssignmentPropertiesAdditionalDataResponse({
  /// Exemption category of this assignment
  final pulumi.Input<String?>? exemptionCategory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exemptionCategory': ?exemptionCategory};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exemptionCategory: pulumi.decodeOptionalInput(
        map['exemptionCategory'],
        pulumi.decodeString,
      ),
    );
  }
}
