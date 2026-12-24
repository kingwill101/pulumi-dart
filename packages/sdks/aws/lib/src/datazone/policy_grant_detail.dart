// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_grant_detail_add_to_project_member_pool.dart';
import 'policy_grant_detail_create_asset_type.dart';
import 'policy_grant_detail_create_domain_unit.dart';
import 'policy_grant_detail_create_environment_profile.dart';
import 'policy_grant_detail_create_form_type.dart';
import 'policy_grant_detail_create_glossary.dart';
import 'policy_grant_detail_create_project.dart';
import 'policy_grant_detail_create_project_from_project_profile.dart';
import 'policy_grant_detail_override_domain_unit_owners.dart';
import 'policy_grant_detail_override_project_owners.dart';
import 'policy_grant_detail_use_asset_type.dart';

class const PolicyGrantDetail({
  /// Configuration for the `ADD_TO_PROJECT_MEMBER_POOL` policy type. See `addToProjectMemberPool` Block below.
  final pulumi.Input<PolicyGrantDetailAddToProjectMemberPool?>?
  addToProjectMemberPool,

  /// Configuration for the `CREATE_ASSET_TYPE` policy type. See `createAssetType` Block below.
  final pulumi.Input<PolicyGrantDetailCreateAssetType?>? createAssetType,

  /// Configuration for the `CREATE_DOMAIN_UNIT` policy type. See `createDomainUnit` Block below.
  final pulumi.Input<PolicyGrantDetailCreateDomainUnit?>? createDomainUnit,

  /// Configuration for the `CREATE_ENVIRONMENT` policy type. Empty block.
  final pulumi.Input<Map<String, dynamic>?>? createEnvironment,

  /// Configuration for the `CREATE_ENVIRONMENT_FROM_BLUEPRINT` policy type. Empty block.
  final pulumi.Input<Map<String, dynamic>?>? createEnvironmentFromBlueprint,

  /// Configuration for the `CREATE_ENVIRONMENT_PROFILE` policy type. See `createEnvironmentProfile` Block below.
  final pulumi.Input<PolicyGrantDetailCreateEnvironmentProfile?>?
  createEnvironmentProfile,

  /// Configuration for the `CREATE_FORM_TYPE` policy type. See `createFormType` Block below.
  final pulumi.Input<PolicyGrantDetailCreateFormType?>? createFormType,

  /// Configuration for the `CREATE_GLOSSARY` policy type. See `createGlossary` Block below.
  final pulumi.Input<PolicyGrantDetailCreateGlossary?>? createGlossary,

  /// Configuration for the `CREATE_PROJECT` policy type. See `createProject` Block below.
  final pulumi.Input<PolicyGrantDetailCreateProject?>? createProject,

  /// Configuration for the `CREATE_PROJECT_FROM_PROJECT_PROFILE` policy type. See `createProjectFromProjectProfile` Block below.
  final pulumi.Input<PolicyGrantDetailCreateProjectFromProjectProfile?>?
  createProjectFromProjectProfile,

  /// Configuration for the `DELEGATE_CREATE_ENVIRONMENT_PROFILE` policy type. Empty block.
  final pulumi.Input<Map<String, dynamic>?>? delegateCreateEnvironmentProfile,

  /// Configuration for the `OVERRIDE_DOMAIN_UNIT_OWNERS` policy type. See `overrideDomainUnitOwners` Block below.
  final pulumi.Input<PolicyGrantDetailOverrideDomainUnitOwners?>?
  overrideDomainUnitOwners,

  /// Configuration for the `OVERRIDE_PROJECT_OWNERS` policy type. See `overrideProjectOwners` Block below.
  final pulumi.Input<PolicyGrantDetailOverrideProjectOwners?>?
  overrideProjectOwners,

  /// Configuration for the `USE_ASSET_TYPE` policy type. See `useAssetType` Block below.
  final pulumi.Input<PolicyGrantDetailUseAssetType?>? useAssetType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addToProjectMemberPool':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyGrantDetailAddToProjectMemberPool,
            Map<String, dynamic>
          >(addToProjectMemberPool, (value) => value.toMap()),
      'createAssetType':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyGrantDetailCreateAssetType,
            Map<String, dynamic>
          >(createAssetType, (value) => value.toMap()),
      'createDomainUnit':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyGrantDetailCreateDomainUnit,
            Map<String, dynamic>
          >(createDomainUnit, (value) => value.toMap()),
      'createEnvironment': ?createEnvironment,
      'createEnvironmentFromBlueprint': ?createEnvironmentFromBlueprint,
      'createEnvironmentProfile':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyGrantDetailCreateEnvironmentProfile,
            Map<String, dynamic>
          >(createEnvironmentProfile, (value) => value.toMap()),
      'createFormType':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyGrantDetailCreateFormType,
            Map<String, dynamic>
          >(createFormType, (value) => value.toMap()),
      'createGlossary':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyGrantDetailCreateGlossary,
            Map<String, dynamic>
          >(createGlossary, (value) => value.toMap()),
      'createProject':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyGrantDetailCreateProject,
            Map<String, dynamic>
          >(createProject, (value) => value.toMap()),
      'createProjectFromProjectProfile':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyGrantDetailCreateProjectFromProjectProfile,
            Map<String, dynamic>
          >(createProjectFromProjectProfile, (value) => value.toMap()),
      'delegateCreateEnvironmentProfile': ?delegateCreateEnvironmentProfile,
      'overrideDomainUnitOwners':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyGrantDetailOverrideDomainUnitOwners,
            Map<String, dynamic>
          >(overrideDomainUnitOwners, (value) => value.toMap()),
      'overrideProjectOwners':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyGrantDetailOverrideProjectOwners,
            Map<String, dynamic>
          >(overrideProjectOwners, (value) => value.toMap()),
      'useAssetType':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyGrantDetailUseAssetType,
            Map<String, dynamic>
          >(useAssetType, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addToProjectMemberPool: pulumi.decodeOptionalObjectInput(
        map['addToProjectMemberPool'],
        PolicyGrantDetailAddToProjectMemberPool.fromMap,
      ),
      createAssetType: pulumi.decodeOptionalObjectInput(
        map['createAssetType'],
        PolicyGrantDetailCreateAssetType.fromMap,
      ),
      createDomainUnit: pulumi.decodeOptionalObjectInput(
        map['createDomainUnit'],
        PolicyGrantDetailCreateDomainUnit.fromMap,
      ),
      createEnvironment: pulumi.decodeOptionalInput(
        map['createEnvironment'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      createEnvironmentFromBlueprint: pulumi.decodeOptionalInput(
        map['createEnvironmentFromBlueprint'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      createEnvironmentProfile: pulumi.decodeOptionalObjectInput(
        map['createEnvironmentProfile'],
        PolicyGrantDetailCreateEnvironmentProfile.fromMap,
      ),
      createFormType: pulumi.decodeOptionalObjectInput(
        map['createFormType'],
        PolicyGrantDetailCreateFormType.fromMap,
      ),
      createGlossary: pulumi.decodeOptionalObjectInput(
        map['createGlossary'],
        PolicyGrantDetailCreateGlossary.fromMap,
      ),
      createProject: pulumi.decodeOptionalObjectInput(
        map['createProject'],
        PolicyGrantDetailCreateProject.fromMap,
      ),
      createProjectFromProjectProfile: pulumi.decodeOptionalObjectInput(
        map['createProjectFromProjectProfile'],
        PolicyGrantDetailCreateProjectFromProjectProfile.fromMap,
      ),
      delegateCreateEnvironmentProfile: pulumi.decodeOptionalInput(
        map['delegateCreateEnvironmentProfile'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      overrideDomainUnitOwners: pulumi.decodeOptionalObjectInput(
        map['overrideDomainUnitOwners'],
        PolicyGrantDetailOverrideDomainUnitOwners.fromMap,
      ),
      overrideProjectOwners: pulumi.decodeOptionalObjectInput(
        map['overrideProjectOwners'],
        PolicyGrantDetailOverrideProjectOwners.fromMap,
      ),
      useAssetType: pulumi.decodeOptionalObjectInput(
        map['useAssetType'],
        PolicyGrantDetailUseAssetType.fromMap,
      ),
    );
  }
}
