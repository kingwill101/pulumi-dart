// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'my_workbook_user_assigned_identities_response.dart';

/// Customer Managed Identity
class const MyWorkbookManagedIdentityResponse({
  /// The identity type.
  final pulumi.Input<String?>? type,

  /// Customer Managed Identity
  final pulumi.Input<MyWorkbookUserAssignedIdentitiesResponse?>?
  userAssignedIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': ?type,
      'userAssignedIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            MyWorkbookUserAssignedIdentitiesResponse,
            Map<String, dynamic>
          >(userAssignedIdentities, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      userAssignedIdentities: pulumi.decodeOptionalObjectInput(
        map['userAssignedIdentities'],
        MyWorkbookUserAssignedIdentitiesResponse.fromMap,
      ),
    );
  }
}
