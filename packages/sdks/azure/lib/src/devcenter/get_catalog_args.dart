// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_get_catalog_get_catalog_args_doc}
/// Arguments for getCatalog.
/// {@endtemplate}
/// {@macro pulumi_devcenter_get_catalog_get_catalog_args_doc}
class const GetCatalogArgs({
  /// Specifies the Dev Center Id within which this Dev Center Catalog should exist.
  required final pulumi.Input<String> devCenterId,

  /// The name of this Dev Center Catalog.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'devCenterId': devCenterId, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devCenterId: pulumi.decodeInput(map['devCenterId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
