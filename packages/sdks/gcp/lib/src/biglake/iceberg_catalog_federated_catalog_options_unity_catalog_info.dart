// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IcebergCatalogFederatedCatalogOptionsUnityCatalogInfo({
  /// The name of the catalog within the Unity Catalog instance.
  required final pulumi.Input<String> catalogName,

  /// The Databricks workspace instance name.
  required final pulumi.Input<String> instanceName,

  /// The application ID of the Databricks service principal for OIDC authentication.
  final pulumi.Input<String?>? servicePrincipalApplicationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogName': catalogName,
      'instanceName': instanceName,
      'servicePrincipalApplicationId': ?servicePrincipalApplicationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogName: pulumi.decodeInput(map['catalogName'], pulumi.decodeString),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      servicePrincipalApplicationId: pulumi.decodeOptionalInput(
        map['servicePrincipalApplicationId'],
        pulumi.decodeString,
      ),
    );
  }
}
