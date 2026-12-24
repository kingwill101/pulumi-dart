// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'formula_properties_from_vm_response.dart';
import 'lab_virtual_machine_creation_parameter_response.dart';
import 'system_data_response.dart';

/// Result data returned by getFormula.
class const GetFormulaResult({
  /// The author of the formula.
  final String? author,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The creation date of the formula.
  final String? creationDate,

  /// The description of the formula.
  final String? description,

  /// The content of the formula.
  final LabVirtualMachineCreationParameterResponse? formulaContent,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The OS type of the formula.
  final String? osType,

  /// The provisioning status of the resource.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The unique immutable identifier of a resource (Guid).
  final String? uniqueIdentifier,

  /// Information about a VM from which a formula is to be created.
  final FormulaPropertiesFromVmResponse? vm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'author': ?author,
      'azureApiVersion': ?azureApiVersion,
      'creationDate': ?creationDate,
      'description': ?description,
      'formulaContent': ?formulaContent?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'osType': ?osType,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'uniqueIdentifier': ?uniqueIdentifier,
      'vm': ?vm?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      author: pulumi.decodeOptional(map['author'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      creationDate: pulumi.decodeOptional(
        map['creationDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      formulaContent: pulumi.decodeNullableObject(
        map['formulaContent'],
        LabVirtualMachineCreationParameterResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      osType: pulumi.decodeOptional(map['osType'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uniqueIdentifier: pulumi.decodeOptional(
        map['uniqueIdentifier'],
        pulumi.decodeString,
      ),
      vm: pulumi.decodeNullableObject(
        map['vm'],
        FormulaPropertiesFromVmResponse.fromMap,
      ),
    );
  }
}
