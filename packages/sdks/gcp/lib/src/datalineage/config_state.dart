// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_ingestion.dart';

/// Input properties used for looking up and filtering Config resources.
class const ConfigState({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Used for optimistic concurrency control when patching config.
  final pulumi.Input<String?>? etag,

  /// Defines how Lineage should be ingested for this resource.
  /// Structure is documented below.
  final pulumi.Input<ConfigIngestion?>? ingestion,

  /// The region of the data lineage configuration for integration.
  final pulumi.Input<String?>? location,

  /// Identifier. The resource name of the config.
  /// Format: organizations/{organization_id}/locations/{location}/config,
  /// folders/{folder_id}/locations/{location}/config,
  /// projects/{project_id}/locations/{location}/config,
  /// or projects/{project_number}/locations/{location}/config.
  final pulumi.Input<String?>? name,

  /// Parent scope for the config.
  /// Format: projects/{project-id|project-number} or folders/{folder-number} or organizations/{organization-number}.
  final pulumi.Input<String?>? parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'etag': ?etag,
      'ingestion':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigIngestion,
            Map<String, dynamic>
          >(ingestion, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'parent': ?parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      ingestion: pulumi.decodeOptionalObjectInput(
        map['ingestion'],
        ConfigIngestion.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
    );
  }
}
