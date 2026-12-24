// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_biglake_catalog_catalog_args_doc}
/// The set of arguments for Catalog.
/// {@endtemplate}
/// {@macro pulumi_biglake_catalog_catalog_args_doc}
class const CatalogArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The geographic location where the Catalog should reside.
  required final pulumi.Input<String> location,

  /// The name of the Catalog. Format:
  /// projects/{project_id_or_number}/locations/{locationId}/catalogs/{catalogId}
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'location': location,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
