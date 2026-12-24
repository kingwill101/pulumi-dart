// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'license_details_response.dart';
import 'system_data_response.dart';

/// Describes a license in a hybrid machine.
class const LicenseResponse({
  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  required final pulumi.Input<String> id,

  /// Describes the properties of a License.
  final pulumi.Input<LicenseDetailsResponse?>? licenseDetails,

  /// The type of the license resource.
  final pulumi.Input<String?>? licenseType,

  /// The geo-location where the resource lives
  required final pulumi.Input<String> location,

  /// The name of the resource
  required final pulumi.Input<String> name,

  /// The provisioning state, which only appears in the response.
  required final pulumi.Input<String> provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Describes the tenant id.
  final pulumi.Input<String?>? tenantId,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'licenseDetails':
          ?pulumi.Input.mapOptionalInputValue<
            LicenseDetailsResponse,
            Map<String, dynamic>
          >(licenseDetails, (value) => value.toMap()),
      'licenseType': ?licenseType,
      'location': location,
      'name': name,
      'provisioningState': provisioningState,
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'tenantId': ?tenantId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      licenseDetails: pulumi.decodeOptionalObjectInput(
        map['licenseDetails'],
        LicenseDetailsResponse.fromMap,
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
