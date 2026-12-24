// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_access_package_get_access_package_args_doc}
/// Arguments for getAccessPackage.
/// {@endtemplate}
/// {@macro pulumi_index_get_access_package_get_access_package_args_doc}
class const GetAccessPackageArgs({
  /// The ID of the Catalog this access package is in.
  final pulumi.Input<String?>? catalogId,

  /// The display name of the access package.
  final pulumi.Input<String?>? displayName,

  /// The ID of this access package.
  ///
  /// &gt; Either `objectId`, or both `catalogId` and `displayName`, must be specified.
  final pulumi.Input<String?>? objectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'displayName': ?displayName,
      'objectId': ?objectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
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
