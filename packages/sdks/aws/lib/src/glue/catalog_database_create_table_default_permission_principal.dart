// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CatalogDatabaseCreateTableDefaultPermissionPrincipal({
  /// Identifier for the Lake Formation principal.
  final pulumi.Input<String?>? dataLakePrincipalIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataLakePrincipalIdentifier': ?dataLakePrincipalIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataLakePrincipalIdentifier: pulumi.decodeOptionalInput(
        map['dataLakePrincipalIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
