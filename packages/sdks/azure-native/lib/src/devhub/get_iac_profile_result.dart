// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iac_template_properties_response.dart';
import 'stage_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getIacProfile.
class const GetIacProfileResult({
  /// Determines the authorization status of requests.
  final String? authStatus,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Repository Branch Name
  final String? branchName,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The status of the Pull Request submitted against the users repository.
  final String? prStatus,

  /// The number associated with the submitted pull request.
  final int? pullNumber,

  /// Repository Main Branch
  final String? repositoryMainBranch,

  /// Repository Name
  final String? repositoryName,

  /// Repository Owner
  final String? repositoryOwner,
  final List<StagePropertiesResponse>? stages,

  /// Terraform Storage Account Name
  final String? storageAccountName,

  /// Terraform Storage Account Resource Group
  final String? storageAccountResourceGroup,

  /// Terraform Storage Account Subscription
  final String? storageAccountSubscription,

  /// Terraform Container Name
  final String? storageContainerName,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,
  final List<IacTemplatePropertiesResponse>? templates,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authStatus': ?authStatus,
      'azureApiVersion': ?azureApiVersion,
      'branchName': ?branchName,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'prStatus': ?prStatus,
      'pullNumber': ?pullNumber,
      'repositoryMainBranch': ?repositoryMainBranch,
      'repositoryName': ?repositoryName,
      'repositoryOwner': ?repositoryOwner,
      'stages': ?switch (stages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            StagePropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'storageAccountName': ?storageAccountName,
      'storageAccountResourceGroup': ?storageAccountResourceGroup,
      'storageAccountSubscription': ?storageAccountSubscription,
      'storageContainerName': ?storageContainerName,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'templates': ?switch (templates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            IacTemplatePropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authStatus: pulumi.decodeOptional(map['authStatus'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      branchName: pulumi.decodeOptional(map['branchName'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      prStatus: pulumi.decodeOptional(map['prStatus'], pulumi.decodeString),
      pullNumber: pulumi.decodeOptional(map['pullNumber'], pulumi.decodeInt),
      repositoryMainBranch: pulumi.decodeOptional(
        map['repositoryMainBranch'],
        pulumi.decodeString,
      ),
      repositoryName: pulumi.decodeOptional(
        map['repositoryName'],
        pulumi.decodeString,
      ),
      repositoryOwner: pulumi.decodeOptional(
        map['repositoryOwner'],
        pulumi.decodeString,
      ),
      stages: pulumi.decodeOptional(
        map['stages'],
        (value) =>
            pulumi.decodeObjectList(value, StagePropertiesResponse.fromMap),
      ),
      storageAccountName: pulumi.decodeOptional(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      storageAccountResourceGroup: pulumi.decodeOptional(
        map['storageAccountResourceGroup'],
        pulumi.decodeString,
      ),
      storageAccountSubscription: pulumi.decodeOptional(
        map['storageAccountSubscription'],
        pulumi.decodeString,
      ),
      storageContainerName: pulumi.decodeOptional(
        map['storageContainerName'],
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
      templates: pulumi.decodeOptional(
        map['templates'],
        (value) => pulumi.decodeObjectList(
          value,
          IacTemplatePropertiesResponse.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
