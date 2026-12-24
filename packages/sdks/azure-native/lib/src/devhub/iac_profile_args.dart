// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iac_template_properties.dart';
import 'stage_properties.dart';

/// {@template pulumi_devhub_iac_profile_args_doc}
/// The set of arguments for IacProfile.
/// {@endtemplate}
/// {@macro pulumi_devhub_iac_profile_args_doc}
class const IacProfileArgs({
  /// Repository Branch Name
  final pulumi.Input<String?>? branchName,

  /// The name of the IacProfile.
  final pulumi.Input<String?>? iacProfileName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Repository Main Branch
  final pulumi.Input<String?>? repositoryMainBranch,

  /// Repository Name
  final pulumi.Input<String?>? repositoryName,

  /// Repository Owner
  final pulumi.Input<String?>? repositoryOwner,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
  final pulumi.Input<List<StageProperties>?>? stages,

  /// Terraform Storage Account Name
  final pulumi.Input<String?>? storageAccountName,

  /// Terraform Storage Account Resource Group
  final pulumi.Input<String?>? storageAccountResourceGroup,

  /// Terraform Storage Account Subscription
  final pulumi.Input<String?>? storageAccountSubscription,

  /// Terraform Container Name
  final pulumi.Input<String?>? storageContainerName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<List<IacTemplateProperties>?>? templates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branchName': ?branchName,
      'iacProfileName': ?iacProfileName,
      'location': ?location,
      'repositoryMainBranch': ?repositoryMainBranch,
      'repositoryName': ?repositoryName,
      'repositoryOwner': ?repositoryOwner,
      'resourceGroupName': resourceGroupName,
      'stages':
          ?pulumi.Input.mapOptionalInputValue<
            List<StageProperties>,
            List<Map<String, dynamic>>
          >(
            stages,
            (value) =>
                pulumi.Input.encodeList<StageProperties, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'storageAccountName': ?storageAccountName,
      'storageAccountResourceGroup': ?storageAccountResourceGroup,
      'storageAccountSubscription': ?storageAccountSubscription,
      'storageContainerName': ?storageContainerName,
      'tags': ?tags,
      'templates':
          ?pulumi.Input.mapOptionalInputValue<
            List<IacTemplateProperties>,
            List<Map<String, dynamic>>
          >(
            templates,
            (value) =>
                pulumi.Input.encodeList<
                  IacTemplateProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branchName: pulumi.decodeOptionalInput(
        map['branchName'],
        pulumi.decodeString,
      ),
      iacProfileName: pulumi.decodeOptionalInput(
        map['iacProfileName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      repositoryMainBranch: pulumi.decodeOptionalInput(
        map['repositoryMainBranch'],
        pulumi.decodeString,
      ),
      repositoryName: pulumi.decodeOptionalInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
      repositoryOwner: pulumi.decodeOptionalInput(
        map['repositoryOwner'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      stages: pulumi.decodeOptionalInput(
        map['stages'],
        (value) => pulumi.decodeObjectList(value, StageProperties.fromMap),
      ),
      storageAccountName: pulumi.decodeOptionalInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      storageAccountResourceGroup: pulumi.decodeOptionalInput(
        map['storageAccountResourceGroup'],
        pulumi.decodeString,
      ),
      storageAccountSubscription: pulumi.decodeOptionalInput(
        map['storageAccountSubscription'],
        pulumi.decodeString,
      ),
      storageContainerName: pulumi.decodeOptionalInput(
        map['storageContainerName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templates: pulumi.decodeOptionalInput(
        map['templates'],
        (value) =>
            pulumi.decodeObjectList(value, IacTemplateProperties.fromMap),
      ),
    );
  }
}
