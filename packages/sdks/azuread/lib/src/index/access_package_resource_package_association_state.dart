// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AccessPackageResourcePackageAssociation resources.
class const AccessPackageResourcePackageAssociationState({
  /// The ID of access package this resource association is configured to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? accessPackageId,

  /// The role of access type to the specified resource. Valid values are `Member`, or `Owner` The default is `Member`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? accessType,

  /// The ID of the catalog association from the `azuread.AccessPackageResourceCatalogAssociation` resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? catalogResourceAssociationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPackageId': ?accessPackageId,
      'accessType': ?accessType,
      'catalogResourceAssociationId': ?catalogResourceAssociationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPackageId: pulumi.decodeOptionalInput(
        map['accessPackageId'],
        pulumi.decodeString,
      ),
      accessType: pulumi.decodeOptionalInput(
        map['accessType'],
        pulumi.decodeString,
      ),
      catalogResourceAssociationId: pulumi.decodeOptionalInput(
        map['catalogResourceAssociationId'],
        pulumi.decodeString,
      ),
    );
  }
}
