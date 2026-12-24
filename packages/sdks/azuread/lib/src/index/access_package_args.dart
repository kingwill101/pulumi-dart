// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_access_package_access_package_args_doc}
/// The set of arguments for AccessPackage.
/// {@endtemplate}
/// {@macro pulumi_index_access_package_access_package_args_doc}
class const AccessPackageArgs({
  /// The ID of the Catalog this access package will be created in.
  required final pulumi.Input<String> catalogId,

  /// The description of the access package.
  required final pulumi.Input<String> description,

  /// The display name of the access package.
  required final pulumi.Input<String> displayName,

  /// Whether the access package is hidden from the requestor.
  final pulumi.Input<bool?>? hidden,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': catalogId,
      'description': description,
      'displayName': displayName,
      'hidden': ?hidden,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeInput(map['catalogId'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      hidden: pulumi.decodeOptionalInput(map['hidden'], pulumi.decodeBool),
    );
  }
}
