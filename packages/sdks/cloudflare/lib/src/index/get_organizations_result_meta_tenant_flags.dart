// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOrganizationsResultMetaTenantFlags({
  required final pulumi.Input<String> accountCreation,
  required final pulumi.Input<String> accountCreationAppliesTenantDefaults,
  required final pulumi.Input<String> accountDeletion,
  required final pulumi.Input<String> accountMigration,
  required final pulumi.Input<String> accountMobility,
  required final pulumi.Input<String> enterpriseCapability,
  required final pulumi.Input<String> memberManagement,
  required final pulumi.Input<String> subOrgCreation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountCreation': accountCreation,
      'accountCreationAppliesTenantDefaults':
          accountCreationAppliesTenantDefaults,
      'accountDeletion': accountDeletion,
      'accountMigration': accountMigration,
      'accountMobility': accountMobility,
      'enterpriseCapability': enterpriseCapability,
      'memberManagement': memberManagement,
      'subOrgCreation': subOrgCreation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountCreation: pulumi.decodeInput(
        map['accountCreation'],
        pulumi.decodeString,
      ),
      accountCreationAppliesTenantDefaults: pulumi.decodeInput(
        map['accountCreationAppliesTenantDefaults'],
        pulumi.decodeString,
      ),
      accountDeletion: pulumi.decodeInput(
        map['accountDeletion'],
        pulumi.decodeString,
      ),
      accountMigration: pulumi.decodeInput(
        map['accountMigration'],
        pulumi.decodeString,
      ),
      accountMobility: pulumi.decodeInput(
        map['accountMobility'],
        pulumi.decodeString,
      ),
      enterpriseCapability: pulumi.decodeInput(
        map['enterpriseCapability'],
        pulumi.decodeString,
      ),
      memberManagement: pulumi.decodeInput(
        map['memberManagement'],
        pulumi.decodeString,
      ),
      subOrgCreation: pulumi.decodeInput(
        map['subOrgCreation'],
        pulumi.decodeString,
      ),
    );
  }
}
