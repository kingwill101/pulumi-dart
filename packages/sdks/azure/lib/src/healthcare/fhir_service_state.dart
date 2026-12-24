// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fhir_service_authentication.dart';
import 'fhir_service_cors.dart';
import 'fhir_service_identity.dart';
import 'fhir_service_oci_artifact.dart';

/// Input properties used for looking up and filtering FhirService resources.
class const FhirServiceState({
  /// A list of the access policies of the service instance.
  final pulumi.Input<List<String>?>? accessPolicyObjectIds,

  /// An `authentication` block as defined below.
  final pulumi.Input<FhirServiceAuthentication?>? authentication,

  /// Specifies the name of the storage account which the operation configuration information is exported to.
  final pulumi.Input<String?>? configurationExportStorageAccountName,

  /// A list of azure container registry settings used for convert data operation of the service instance.
  final pulumi.Input<List<String>?>? containerRegistryLoginServerUrls,

  /// A `cors` block as defined below.
  final pulumi.Input<FhirServiceCors?>? cors,

  /// An `identity` block as defined below.
  final pulumi.Input<FhirServiceIdentity?>? identity,

  /// Specifies the kind of the Healthcare FHIR Service. Possible values are: `fhir-Stu3` and `fhir-R4`. Defaults to `fhir-R4`. Changing this forces a new Healthcare FHIR Service to be created.
  final pulumi.Input<String?>? kind,

  /// Specifies the Azure Region where the Healthcare FHIR Service should be created. Changing this forces a new Healthcare FHIR Service to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Healthcare FHIR Service. Changing this forces a new Healthcare FHIR Service to be created.
  final pulumi.Input<String?>? name,

  /// [A list](https://www.terraform.io/docs/configuration/attr-as-blocks.html) of `ociArtifact` objects as defined below to describe [OCI artifacts for export](https://learn.microsoft.com/en-gb/azure/healthcare-apis/fhir/de-identified-export).
  final pulumi.Input<List<FhirServiceOciArtifact>?>? ociArtifacts,

  /// Whether public networks access is enabled.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// Specifies the name of the Resource Group in which to create the Healthcare FHIR Service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags to assign to the Healthcare FHIR Service.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the id of the Healthcare Workspace where the Healthcare FHIR Service should exist. Changing this forces a new Healthcare FHIR Service to be created.
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyObjectIds': ?accessPolicyObjectIds,
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FhirServiceAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'configurationExportStorageAccountName':
          ?configurationExportStorageAccountName,
      'containerRegistryLoginServerUrls': ?containerRegistryLoginServerUrls,
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            FhirServiceCors,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            FhirServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'ociArtifacts':
          ?pulumi.Input.mapOptionalInputValue<
            List<FhirServiceOciArtifact>,
            List<Map<String, dynamic>>
          >(
            ociArtifacts,
            (value) =>
                pulumi.Input.encodeList<
                  FhirServiceOciArtifact,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicyObjectIds: pulumi.decodeOptionalInput(
        map['accessPolicyObjectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FhirServiceAuthentication.fromMap,
      ),
      configurationExportStorageAccountName: pulumi.decodeOptionalInput(
        map['configurationExportStorageAccountName'],
        pulumi.decodeString,
      ),
      containerRegistryLoginServerUrls: pulumi.decodeOptionalInput(
        map['containerRegistryLoginServerUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cors: pulumi.decodeOptionalObjectInput(
        map['cors'],
        FhirServiceCors.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        FhirServiceIdentity.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ociArtifacts: pulumi.decodeOptionalInput(
        map['ociArtifacts'],
        (value) =>
            pulumi.decodeObjectList(value, FhirServiceOciArtifact.fromMap),
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
