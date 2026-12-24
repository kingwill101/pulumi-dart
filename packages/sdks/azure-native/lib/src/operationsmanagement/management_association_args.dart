// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_association_properties.dart';

/// {@template pulumi_operationsmanagement_management_association_args_doc}
/// The set of arguments for ManagementAssociation.
/// {@endtemplate}
/// {@macro pulumi_operationsmanagement_management_association_args_doc}
class const ManagementAssociationArgs({
  /// Resource location
  final pulumi.Input<String?>? location,

  /// User ManagementAssociation Name.
  final pulumi.Input<String?>? managementAssociationName,

  /// Properties for ManagementAssociation object supported by the OperationsManagement resource provider.
  final pulumi.Input<ManagementAssociationProperties?>? properties,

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
      'location': ?location,
      'managementAssociationName': ?managementAssociationName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementAssociationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'providerName': providerName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'resourceType': resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managementAssociationName: pulumi.decodeOptionalInput(
        map['managementAssociationName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ManagementAssociationProperties.fromMap,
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
