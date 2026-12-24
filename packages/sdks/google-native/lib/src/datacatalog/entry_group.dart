import 'package:pulumi/pulumi.dart' as pulumi;

import 'entry_group_args.dart';
import 'google_cloud_datacatalog_v1_system_timestamps_response.dart';

/// Creates an entry group. An entry group contains logically related entries together with [Cloud Identity and Access Management](/data-catalog/docs/concepts/iam) policies. These policies specify users who can create, edit, and view entries within entry groups. Data Catalog automatically creates entry groups with names that start with the `@` symbol for the following resources: * BigQuery entries (`@bigquery`) * Pub/Sub topics (`@pubsub`) * Dataproc Metastore services (`@dataproc_metastore_{SERVICE_NAME_HASH}`) You can create your own entry groups for Cloud Storage fileset entries and custom entries together with the corresponding IAM policies. User-created entry groups can't contain the `@` symbol, it is reserved for automatically created groups. Entry groups, like entries, can be searched. A maximum of 10,000 entry groups may be created per organization across all locations. You must enable the Data Catalog API in the project identified by the `parent` parameter. For more information, see [Data Catalog resource project](https://cloud.google.com/data-catalog/docs/concepts/resource-project).
class EntryGroup extends pulumi.CustomResource {
  /// Timestamps of the entry group. Default value is empty.
  late final pulumi.Output<GoogleCloudDatacatalogV1SystemTimestampsResponse>
  dataCatalogTimestamps;

  /// Entry group description. Can consist of several sentences or paragraphs that describe the entry group contents. Default value is an empty string.
  late final pulumi.Output<String> description;

  /// A short name to identify the entry group, for example, "analytics data - jan 2011". Default value is an empty string.
  late final pulumi.Output<String> displayName;

  /// Required. The ID of the entry group to create. The ID must contain only letters (a-z, A-Z), numbers (0-9), underscores (_), and must start with a letter or underscore. The maximum size is 64 bytes when encoded in UTF-8.
  late final pulumi.Output<String> entryGroupId;
  late final pulumi.Output<String> location;

  /// The resource name of the entry group in URL format. Note: The entry group itself and its child resources might not be stored in the location specified in its name.
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// Creates a new [EntryGroup].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [EntryGroup]. {@macro pulumi_datacatalog_v1_entry_group_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  EntryGroup(
    String name, {
    EntryGroupArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:datacatalog/v1:EntryGroup',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['entryGroupId', 'location', 'project'],
         ).merge(options),
       ) {
    dataCatalogTimestamps =
        registerOutput<GoogleCloudDatacatalogV1SystemTimestampsResponse>(
          'dataCatalogTimestamps',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDatacatalogV1SystemTimestampsResponse.fromMap,
          ),
        );
    description = registerOutput<String>('description');
    displayName = registerOutput<String>('displayName');
    entryGroupId = registerOutput<String>('entryGroupId');
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
  }

  /// Creates a typed reference to an existing [EntryGroup] resource.
  EntryGroup.reference(String urn)
    : super(
        'google-native:datacatalog/v1:EntryGroup',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    dataCatalogTimestamps =
        registerOutput<GoogleCloudDatacatalogV1SystemTimestampsResponse>(
          'dataCatalogTimestamps',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDatacatalogV1SystemTimestampsResponse.fromMap,
          ),
        );
    description = registerOutput<String>('description');
    displayName = registerOutput<String>('displayName');
    entryGroupId = registerOutput<String>('entryGroupId');
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
  }
}
