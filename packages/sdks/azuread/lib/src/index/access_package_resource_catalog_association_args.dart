// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_access_package_resource_catalog_association_access_package_resource_catalog_association_args_doc}
/// The set of arguments for AccessPackageResourceCatalogAssociation.
/// {@endtemplate}
/// {@macro pulumi_index_access_package_resource_catalog_association_access_package_resource_catalog_association_args_doc}
class const AccessPackageResourceCatalogAssociationArgs({
  /// The unique ID of the access package catalog. Changing this forces a new resource to be created.
  required final pulumi.Input<String> catalogId,

  /// The unique identifier of the resource in the origin system. In the case of an Azure AD group, this is the identifier of the group. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceOriginId,

  /// The type of the resource in the origin system, such as `SharePointOnline`, `AadApplication` or `AadGroup`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceOriginSystem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': catalogId,
      'resourceOriginId': resourceOriginId,
      'resourceOriginSystem': resourceOriginSystem,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeInput(map['catalogId'], pulumi.decodeString),
      resourceOriginId: pulumi.decodeInput(
        map['resourceOriginId'],
        pulumi.decodeString,
      ),
      resourceOriginSystem: pulumi.decodeInput(
        map['resourceOriginSystem'],
        pulumi.decodeString,
      ),
    );
  }
}
