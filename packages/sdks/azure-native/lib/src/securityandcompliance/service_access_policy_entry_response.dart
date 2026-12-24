// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An access policy entry.
class const ServiceAccessPolicyEntryResponse({
  /// An Azure AD object ID (User or Apps) that is allowed access to the FHIR service.
  required final pulumi.Input<String> objectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'objectId': objectId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
    );
  }
}
