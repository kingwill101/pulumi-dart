// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties for a Git repository catalog.
class const GitCatalogResponse({
  /// Git branch.
  final pulumi.Input<String?>? branch,

  /// The folder where the catalog items can be found inside the repository.
  final pulumi.Input<String?>? path,

  /// A reference to the Key Vault secret containing a security token to authenticate to a Git repository.
  final pulumi.Input<String?>? secretIdentifier,

  /// Git URI.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': ?branch,
      'path': ?path,
      'secretIdentifier': ?secretIdentifier,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      secretIdentifier: pulumi.decodeOptionalInput(
        map['secretIdentifier'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
