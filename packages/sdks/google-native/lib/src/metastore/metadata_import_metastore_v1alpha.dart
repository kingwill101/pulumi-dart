import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_dump_response_metastore_v1alpha.dart';
import 'metadata_import_metastore_v1alpha_args.dart';

/// Creates a new MetadataImport in a given project and location.
/// Note - this resource's API doesn't support deletion. When deleted, the resource will persist
/// on Google Cloud even though it will be deleted from Pulumi state.
class MetadataImportMetastoreV1alpha extends pulumi.CustomResource {
  /// The time when the metadata import was started.
  late final pulumi.Output<String> createTime;

  /// Immutable. A database dump from a pre-existing metastore's database.
  late final pulumi.Output<DatabaseDumpResponseMetastoreV1alpha> databaseDump;

  /// The description of the metadata import.
  late final pulumi.Output<String> description;

  /// The time when the metadata import finished.
  late final pulumi.Output<String> endTime;
  late final pulumi.Output<String> location;

  /// Required. The ID of the metadata import, which is used as the final component of the metadata import's name.This value must be between 1 and 64 characters long, begin with a letter, end with a letter or number, and consist of alpha-numeric ASCII characters or hyphens.
  late final pulumi.Output<String> metadataImportId;

  /// Immutable. The relative resource name of the metadata import, of the form:projects/{project_number}/locations/{location_id}/services/{service_id}/metadataImports/{metadata_import_id}.
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// Optional. A request ID. Specify a unique request ID to allow the server to ignore the request if it has completed. The server will ignore subsequent requests that provide a duplicate request ID for at least 60 minutes after the first request.For example, if an initial request times out, followed by another request with the same request ID, the server ignores the second request to prevent the creation of duplicate commitments.The request ID must be a valid UUID (https://en.wikipedia.org/wiki/Universally_unique_identifier#Format) A zero UUID (00000000-0000-0000-0000-000000000000) is not supported.
  late final pulumi.Output<String?> requestId;
  late final pulumi.Output<String> serviceId;

  /// The current state of the metadata import.
  late final pulumi.Output<String> state;

  /// The time when the metadata import was last updated.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [MetadataImportMetastoreV1alpha].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [MetadataImportMetastoreV1alpha]. {@macro pulumi_metastore_v1alpha_metadata_import_metastore_v1alpha_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  MetadataImportMetastoreV1alpha(
    String name, {
    MetadataImportMetastoreV1alphaArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:metastore/v1alpha:MetadataImport',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: [
             'location',
             'metadataImportId',
             'project',
             'serviceId',
           ],
         ).merge(options),
       ) {
    createTime = registerOutput<String>('createTime');
    databaseDump = registerOutput<DatabaseDumpResponseMetastoreV1alpha>(
      'databaseDump',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        DatabaseDumpResponseMetastoreV1alpha.fromMap,
      ),
    );
    description = registerOutput<String>('description');
    endTime = registerOutput<String>('endTime');
    location = registerOutput<String>('location');
    metadataImportId = registerOutput<String>('metadataImportId');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    requestId = registerOutput<String?>('requestId');
    serviceId = registerOutput<String>('serviceId');
    state = registerOutput<String>('state');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [MetadataImportMetastoreV1alpha] resource.
  MetadataImportMetastoreV1alpha.reference(String urn)
    : super(
        'google-native:metastore/v1alpha:MetadataImport',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createTime = registerOutput<String>('createTime');
    databaseDump = registerOutput<DatabaseDumpResponseMetastoreV1alpha>(
      'databaseDump',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        DatabaseDumpResponseMetastoreV1alpha.fromMap,
      ),
    );
    description = registerOutput<String>('description');
    endTime = registerOutput<String>('endTime');
    location = registerOutput<String>('location');
    metadataImportId = registerOutput<String>('metadataImportId');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    requestId = registerOutput<String?>('requestId');
    serviceId = registerOutput<String>('serviceId');
    state = registerOutput<String>('state');
    updateTime = registerOutput<String>('updateTime');
  }
}
