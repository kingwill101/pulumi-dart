// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrganizationMetaTenantFlags({
  final pulumi.Input<String?>? accountCreation,
  final pulumi.Input<String?>? accountCreationAppliesTenantDefaults,
  final pulumi.Input<String?>? accountDeletion,
  final pulumi.Input<String?>? accountMigration,
  final pulumi.Input<String?>? accountMobility,
  final pulumi.Input<String?>? enterpriseCapability,
  final pulumi.Input<String?>? memberManagement,
  final pulumi.Input<String?>? subOrgCreation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountCreation': ?accountCreation,
      'accountCreationAppliesTenantDefaults':
          ?accountCreationAppliesTenantDefaults,
      'accountDeletion': ?accountDeletion,
      'accountMigration': ?accountMigration,
      'accountMobility': ?accountMobility,
      'enterpriseCapability': ?enterpriseCapability,
      'memberManagement': ?memberManagement,
      'subOrgCreation': ?subOrgCreation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountCreation: pulumi.decodeOptionalInput(
        map['accountCreation'],
        pulumi.decodeString,
      ),
      accountCreationAppliesTenantDefaults: pulumi.decodeOptionalInput(
        map['accountCreationAppliesTenantDefaults'],
        pulumi.decodeString,
      ),
      accountDeletion: pulumi.decodeOptionalInput(
        map['accountDeletion'],
        pulumi.decodeString,
      ),
      accountMigration: pulumi.decodeOptionalInput(
        map['accountMigration'],
        pulumi.decodeString,
      ),
      accountMobility: pulumi.decodeOptionalInput(
        map['accountMobility'],
        pulumi.decodeString,
      ),
      enterpriseCapability: pulumi.decodeOptionalInput(
        map['enterpriseCapability'],
        pulumi.decodeString,
      ),
      memberManagement: pulumi.decodeOptionalInput(
        map['memberManagement'],
        pulumi.decodeString,
      ),
      subOrgCreation: pulumi.decodeOptionalInput(
        map['subOrgCreation'],
        pulumi.decodeString,
      ),
    );
  }
}
