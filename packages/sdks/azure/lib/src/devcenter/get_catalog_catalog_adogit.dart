// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCatalogCatalogAdogit({
  /// The Git branch of the Dev Center Catalog.
  required final pulumi.Input<String> branch,

  /// A reference to the Key Vault secret containing a security token to authenticate to a Git repository.
  required final pulumi.Input<String> keyVaultKeyUrl,

  /// The folder where the catalog items can be found inside the repository.
  required final pulumi.Input<String> path,

  /// The Git URI of the Dev Center Catalog.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': branch,
      'keyVaultKeyUrl': keyVaultKeyUrl,
      'path': path,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeInput(map['branch'], pulumi.decodeString),
      keyVaultKeyUrl: pulumi.decodeInput(
        map['keyVaultKeyUrl'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
