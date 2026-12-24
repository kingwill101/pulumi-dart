// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AccessPackage resources.
class const AccessPackageState({
  /// The ID of the Catalog this access package will be created in.
  final pulumi.Input<String?>? catalogId,

  /// The description of the access package.
  final pulumi.Input<String?>? description,

  /// The display name of the access package.
  final pulumi.Input<String?>? displayName,

  /// Whether the access package is hidden from the requestor.
  final pulumi.Input<bool?>? hidden,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'description': ?description,
      'displayName': ?displayName,
      'hidden': ?hidden,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      hidden: pulumi.decodeOptionalInput(map['hidden'], pulumi.decodeBool),
    );
  }
}
