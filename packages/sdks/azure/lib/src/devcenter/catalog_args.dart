// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_catalog_adogit.dart';
import 'catalog_catalog_github.dart';

/// {@template pulumi_devcenter_catalog_catalog_args_doc}
/// The set of arguments for Catalog.
/// {@endtemplate}
/// {@macro pulumi_devcenter_catalog_catalog_args_doc}
class const CatalogArgs({
  /// A `catalogAdogit` block as defined below.
  final pulumi.Input<CatalogCatalogAdogit?>? catalogAdogit,

  /// A `catalogGithub` block as defined below.
  final pulumi.Input<CatalogCatalogGithub?>? catalogGithub,

  /// Specifies the Dev Center Id within which this Dev Center Catalog should exist. Changing this forces a new Dev Center Catalog to be created.
  required final pulumi.Input<String> devCenterId,

  /// Specifies the name of this Dev Center Catalog. Changing this forces a new Dev Center to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the Resource Group within which this Dev Center Catalog should exist. Changing this forces a new Dev Center to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogAdogit':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogCatalogAdogit,
            Map<String, dynamic>
          >(catalogAdogit, (value) => value.toMap()),
      'catalogGithub':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogCatalogGithub,
            Map<String, dynamic>
          >(catalogGithub, (value) => value.toMap()),
      'devCenterId': devCenterId,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogAdogit: pulumi.decodeOptionalObjectInput(
        map['catalogAdogit'],
        CatalogCatalogAdogit.fromMap,
      ),
      catalogGithub: pulumi.decodeOptionalObjectInput(
        map['catalogGithub'],
        CatalogCatalogGithub.fromMap,
      ),
      devCenterId: pulumi.decodeInput(map['devCenterId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
