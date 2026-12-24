// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// APIProductAssociation has the API product and its administrative state association.
class const GoogleCloudApigeeV1APIProductAssociationResponse({
  /// API product to be associated with the credential.
  required final pulumi.Input<String> apiproduct,

  /// The API product credential associated status. Valid values are `approved` or `revoked`.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiproduct': apiproduct, 'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiproduct: pulumi.decodeInput(map['apiproduct'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
