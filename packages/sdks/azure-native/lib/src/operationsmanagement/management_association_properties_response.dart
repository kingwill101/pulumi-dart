// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ManagementAssociation properties supported by the OperationsManagement resource provider.
class const ManagementAssociationPropertiesResponse({
  /// The applicationId of the appliance for this association.
  required final pulumi.Input<String> applicationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'applicationId': applicationId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
    );
  }
}
