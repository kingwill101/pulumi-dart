// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_operationsmanagement_get_management_association_args_doc}
/// Arguments for getManagementAssociation.
/// {@endtemplate}
/// {@macro pulumi_operationsmanagement_get_management_association_args_doc}
class const GetManagementAssociationArgs({
  /// User ManagementAssociation Name.
  required final pulumi.Input<String> managementAssociationName,

  /// Provider name for the parent resource.
  required final pulumi.Input<String> providerName,

  /// The name of the resource group to get. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Parent resource name.
  required final pulumi.Input<String> resourceName,

  /// Resource type for the parent resource
  required final pulumi.Input<String> resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementAssociationName': managementAssociationName,
      'providerName': providerName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'resourceType': resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementAssociationName: pulumi.decodeInput(
        map['managementAssociationName'],
        pulumi.decodeString,
      ),
      providerName: pulumi.decodeInput(
        map['providerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
