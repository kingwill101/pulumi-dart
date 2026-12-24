// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_reference_response.dart';
import 'image_validation_error_details_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDevBoxDefinition.
class const GetDevBoxDefinitionResult({
  /// Image reference information for the currently active image (only populated during updates).
  final ImageReferenceResponse? activeImageReference,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Indicates whether Dev Boxes created with this definition are capable of hibernation. Not all images are capable of supporting hibernation. To find out more see https://aka.ms/devbox/hibernate
  final String? hibernateSupport,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Image reference information.
  final ImageReferenceResponse? imageReference,

  /// Details for image validator error. Populated when the image validation is not successful.
  final ImageValidationErrorDetailsResponse? imageValidationErrorDetails,

  /// Validation status of the configured image.
  final String? imageValidationStatus,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The storage type used for the Operating System disk of Dev Boxes created using this definition.
  final String? osStorageType,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// The SKU for Dev Boxes created using this definition.
  final SkuResponse? sku,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Validation status for the Dev Box Definition.
  final String? validationStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeImageReference': ?activeImageReference?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'hibernateSupport': ?hibernateSupport,
      'id': ?id,
      'imageReference': ?imageReference?.toMap(),
      'imageValidationErrorDetails': ?imageValidationErrorDetails?.toMap(),
      'imageValidationStatus': ?imageValidationStatus,
      'location': ?location,
      'name': ?name,
      'osStorageType': ?osStorageType,
      'provisioningState': ?provisioningState,
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'validationStatus': ?validationStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeImageReference: pulumi.decodeNullableObject(
        map['activeImageReference'],
        ImageReferenceResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      hibernateSupport: pulumi.decodeOptional(
        map['hibernateSupport'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageReference: pulumi.decodeNullableObject(
        map['imageReference'],
        ImageReferenceResponse.fromMap,
      ),
      imageValidationErrorDetails: pulumi.decodeNullableObject(
        map['imageValidationErrorDetails'],
        ImageValidationErrorDetailsResponse.fromMap,
      ),
      imageValidationStatus: pulumi.decodeOptional(
        map['imageValidationStatus'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      osStorageType: pulumi.decodeOptional(
        map['osStorageType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      validationStatus: pulumi.decodeOptional(
        map['validationStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
