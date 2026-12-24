// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_organization_meta_tenant_flags.dart';

class const GetOrganizationMeta({
  required final pulumi.Input<bool> areChildAccountsAccessibleByOrgMembers,

  /// Ordered chain of organization tags from the root organization down to
  /// (and including) this organization itself. Root organizations return a
  /// single-element array containing their own tag; sub-organizations return
  /// `[rootTag, ...intermediateTags, parentTag, selfTag]`. Useful for
  /// constructing authorization scopes that need to cover every ancestor
  /// in the hierarchy.
  required final pulumi.Input<List<String>> hierarchyTags,
  required final pulumi.Input<String> managedBy,

  /// Enable features for Organizations.
  required final pulumi.Input<GetOrganizationMetaTenantFlags> tenantFlags,
  required final pulumi.Input<String> tenantType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'areChildAccountsAccessibleByOrgMembers':
          areChildAccountsAccessibleByOrgMembers,
      'hierarchyTags': hierarchyTags,
      'managedBy': managedBy,
      'tenantFlags':
          pulumi.Input.mapInputValue<
            GetOrganizationMetaTenantFlags,
            Map<String, dynamic>
          >(tenantFlags, (value) => value.toMap()),
      'tenantType': tenantType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      areChildAccountsAccessibleByOrgMembers: pulumi.decodeInput(
        map['areChildAccountsAccessibleByOrgMembers'],
        pulumi.decodeBool,
      ),
      hierarchyTags: pulumi.decodeInput(
        map['hierarchyTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      managedBy: pulumi.decodeInput(map['managedBy'], pulumi.decodeString),
      tenantFlags: pulumi.decodeObjectInput(
        map['tenantFlags'],
        GetOrganizationMetaTenantFlags.fromMap,
      ),
      tenantType: pulumi.decodeInput(map['tenantType'], pulumi.decodeString),
    );
  }
}
