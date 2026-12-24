// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_data_share_access_policy_response.dart';
import 'storage_data_share_asset_response.dart';

/// The storage datashare properties
class const StorageDataSharePropertiesResponse({
  /// List of access policies that specify the permission allowed to a managed identity.
  /// For Create - This property is required and cannot be null. If no access policies are provided at creation time, specify an empty array.
  /// For Update - This property is optional. If set to null or not passed, the existing access policies are left unchanged.
  /// If provided with a non-null value, the existing access policies are replaced with the specified list.
  required final pulumi.Input<List<StorageDataShareAccessPolicyResponse>>
  accessPolicies,

  /// List of assets that specify the properties of the shared resources.
  /// For Create - This property is required and cannot be null. If no assets are provided at creation time, specify an empty array.
  /// For Update - This property is optional. If set to null or not passed, the existing assets are left unchanged.
  /// If provided with a non-null value, the existing assets are replaced with the specified list.
  required final pulumi.Input<List<StorageDataShareAssetResponse>> assets,

  /// System-generated GUID identifier for the Storage DataShare. Not a valid input parameter when creating.
  required final pulumi.Input<String> dataShareIdentifier,

  /// The DataShare URI to be shared with the consumer.
  /// URI Format - 'azds://&lt;location&gt;:&lt;dataShareName&gt;:&lt;dataShareIdentifier&gt;'.
  required final pulumi.Input<String> dataShareUri,

  /// Arbitrary description of this Data Share. Max 250 characters.
  final pulumi.Input<String?>? description,

  /// Represents the provisioning state of the storage datashare.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicies':
          pulumi.Input.mapInputValue<
            List<StorageDataShareAccessPolicyResponse>,
            List<Map<String, dynamic>>
          >(
            accessPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  StorageDataShareAccessPolicyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'assets':
          pulumi.Input.mapInputValue<
            List<StorageDataShareAssetResponse>,
            List<Map<String, dynamic>>
          >(
            assets,
            (value) =>
                pulumi.Input.encodeList<
                  StorageDataShareAssetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataShareIdentifier': dataShareIdentifier,
      'dataShareUri': dataShareUri,
      'description': ?description,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicies: pulumi.decodeInput(
        map['accessPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          StorageDataShareAccessPolicyResponse.fromMap,
        ),
      ),
      assets: pulumi.decodeInput(
        map['assets'],
        (value) => pulumi.decodeObjectList(
          value,
          StorageDataShareAssetResponse.fromMap,
        ),
      ),
      dataShareIdentifier: pulumi.decodeInput(
        map['dataShareIdentifier'],
        pulumi.decodeString,
      ),
      dataShareUri: pulumi.decodeInput(
        map['dataShareUri'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
