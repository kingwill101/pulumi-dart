// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sapmigrate_error_sap_instance_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSapInstance.
class const GetSapInstanceResult({
  /// Enter a business function/department identifier to group multiple SIDs.
  final String? application,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The Environment; PRD, QA, DEV, etc to which SAP system belongs to. Select from the list of available dropdown values.
  final String? environment,

  /// Defines the errors related to SAP Instance resource.
  final SAPMigrateErrorSapInstanceResponse? errors,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// This is the SID of the production system in a landscape.  An SAP system could itself be a production SID or a part of a landscape with a different Production SID. This field can be used to relate non-prod SIDs, other components, SID (WEBDISP) to the prod SID. Enter the value of Production SID.
  final String? landscapeSid,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Defines the provisioning states.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// This is the SID of SAP System. Keeping this not equal to ID as different landscapes can have repeated System SID IDs.
  final String? systemSid,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'application': ?application,
      'azureApiVersion': ?azureApiVersion,
      'environment': ?environment,
      'errors': ?errors?.toMap(),
      'id': ?id,
      'landscapeSid': ?landscapeSid,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'systemSid': ?systemSid,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      application: pulumi.decodeOptional(
        map['application'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeOptional(
        map['environment'],
        pulumi.decodeString,
      ),
      errors: pulumi.decodeNullableObject(
        map['errors'],
        SAPMigrateErrorSapInstanceResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      landscapeSid: pulumi.decodeOptional(
        map['landscapeSid'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      systemSid: pulumi.decodeOptional(map['systemSid'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
