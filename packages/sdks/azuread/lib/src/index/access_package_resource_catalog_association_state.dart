// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AccessPackageResourceCatalogAssociation resources.
class const AccessPackageResourceCatalogAssociationState({
  /// The unique ID of the access package catalog. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? catalogId,

  /// The unique identifier of the resource in the origin system. In the case of an Azure AD group, this is the identifier of the group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceOriginId,

  /// The type of the resource in the origin system, such as `SharePointOnline`, `AadApplication` or `AadGroup`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceOriginSystem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'resourceOriginId': ?resourceOriginId,
      'resourceOriginSystem': ?resourceOriginSystem,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      resourceOriginId: pulumi.decodeOptionalInput(
        map['resourceOriginId'],
        pulumi.decodeString,
      ),
      resourceOriginSystem: pulumi.decodeOptionalInput(
        map['resourceOriginSystem'],
        pulumi.decodeString,
      ),
    );
  }
}
