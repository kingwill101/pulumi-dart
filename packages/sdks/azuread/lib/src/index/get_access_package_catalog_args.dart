// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_access_package_catalog_get_access_package_catalog_args_doc}
/// Arguments for getAccessPackageCatalog.
/// {@endtemplate}
/// {@macro pulumi_index_get_access_package_catalog_get_access_package_catalog_args_doc}
class const GetAccessPackageCatalogArgs({
  /// The display name of the access package catalog.
  final pulumi.Input<String?>? displayName,

  /// The ID of this access package catalog.
  ///
  /// &gt; One of `displayName` or `objectId` must be specified.
  final pulumi.Input<String?>? objectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'objectId': ?objectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
    );
  }
}
