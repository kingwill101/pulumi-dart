// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the domain that should used for placement as per this policy.
class const ServicePlacementNonPartiallyPlaceServicePolicyResponse({
  /// The type of placement policy for a service fabric service. Following are the possible values.
  /// Expected value is 'NonPartiallyPlaceService'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(type: pulumi.decodeInput(map['type'], pulumi.decodeString));
  }
}
