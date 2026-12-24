import 'package:pulumi/pulumi.dart' as pulumi;

import 'folder_exclusion_args.dart';

/// Creates a new exclusion in the _Default sink in a specified parent resource. Only log entries belonging to that resource can be excluded. You can have up to 10 exclusions in a resource.
class FolderExclusion extends pulumi.CustomResource {
  /// The creation timestamp of the exclusion.This field may not be present for older exclusions.
  late final pulumi.Output<String> createTime;

  /// Optional. A description of this exclusion.
  late final pulumi.Output<String> description;

  /// Optional. If set to True, then this exclusion is disabled and it does not exclude any log entries. You can update an exclusion to change the value of this field.
  late final pulumi.Output<bool> disabled;

  /// An advanced logs filter (https://cloud.google.com/logging/docs/view/advanced-queries) that matches the log entries to be excluded. By using the sample function (https://cloud.google.com/logging/docs/view/advanced-queries#sample), you can exclude less than 100% of the matching log entries.For example, the following query matches 99% of low-severity log entries from Google Cloud Storage buckets:resource.type=gcs_bucket severity&lt;ERROR sample(insertId, 0.99)
  late final pulumi.Output<String> filter;
  late final pulumi.Output<String> folderId;

  /// A client-assigned identifier, such as "load-balancer-exclusion". Identifiers are limited to 100 characters and can include only letters, digits, underscores, hyphens, and periods. First character has to be alphanumeric.
  late final pulumi.Output<String> name;

  /// The last update timestamp of the exclusion.This field may not be present for older exclusions.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [FolderExclusion].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [FolderExclusion]. {@macro pulumi_logging_v2_folder_exclusion_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  FolderExclusion(
    String name, {
    FolderExclusionArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:logging/v2:FolderExclusion',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['folderId'],
         ).merge(options),
       ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    disabled = registerOutput<bool>('disabled');
    filter = registerOutput<String>('filter');
    folderId = registerOutput<String>('folderId');
    this.name = registerOutput<String>('name');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [FolderExclusion] resource.
  FolderExclusion.reference(String urn)
    : super(
        'google-native:logging/v2:FolderExclusion',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    disabled = registerOutput<bool>('disabled');
    filter = registerOutput<String>('filter');
    folderId = registerOutput<String>('folderId');
    name = registerOutput<String>('name');
    updateTime = registerOutput<String>('updateTime');
  }
}
