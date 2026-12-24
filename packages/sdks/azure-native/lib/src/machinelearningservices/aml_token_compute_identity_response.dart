// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AML token compute identity definition.
class const AmlTokenComputeIdentityResponse({
  /// Monitor compute identity type enum.
  /// Expected value is 'AmlToken'.
  required final pulumi.Input<String> computeIdentityType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'computeIdentityType': computeIdentityType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeIdentityType: pulumi.decodeInput(
        map['computeIdentityType'],
        pulumi.decodeString,
      ),
    );
  }
}
