// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_access_package_catalog_access_package_catalog_args_doc}
/// The set of arguments for AccessPackageCatalog.
/// {@endtemplate}
/// {@macro pulumi_index_access_package_catalog_access_package_catalog_args_doc}
class const AccessPackageCatalogArgs({
  /// The description of the access package catalog.
  required final pulumi.Input<String> description,

  /// The display name of the access package catalog.
  required final pulumi.Input<String> displayName,

  /// Whether the access packages in this catalog can be requested by users outside the tenant.
  final pulumi.Input<bool?>? externallyVisible,

  /// Whether the access packages in this catalog are available for management.
  final pulumi.Input<bool?>? published,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'displayName': displayName,
      'externallyVisible': ?externallyVisible,
      'published': ?published,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      externallyVisible: pulumi.decodeOptionalInput(
        map['externallyVisible'],
        pulumi.decodeBool,
      ),
      published: pulumi.decodeOptionalInput(
        map['published'],
        pulumi.decodeBool,
      ),
    );
  }
}
