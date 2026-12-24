import 'package:pulumi/pulumi.dart' as pulumi;

import 'archive_deployment_args.dart';

/// Creates a new ArchiveDeployment.
class ArchiveDeployment extends pulumi.CustomResource {
  /// The time at which the Archive Deployment was created in milliseconds since the epoch.
  late final pulumi.Output<String> createdAt;
  late final pulumi.Output<String> environmentId;

  /// Input only. The Google Cloud Storage signed URL returned from GenerateUploadUrl and used to upload the Archive zip file.
  late final pulumi.Output<String> gcsUri;

  /// User-supplied key-value pairs used to organize ArchiveDeployments. Label keys must be between 1 and 63 characters long, have a UTF-8 encoding of maximum 128 bytes, and must conform to the following PCRE regular expression: \p{Ll}\p{Lo}{0,62} Label values must be between 1 and 63 characters long, have a UTF-8 encoding of maximum 128 bytes, and must conform to the following PCRE regular expression: [\p{Ll}\p{Lo}\p{N}_-]{0,63} No more than 64 labels can be associated with a given store.
  late final pulumi.Output<Map<String, String>> labels;

  /// Name of the Archive Deployment in the following format: `organizations/{org}/environments/{env}/archiveDeployments/{id}`.
  late final pulumi.Output<String> name;

  /// A reference to the LRO that created this Archive Deployment in the following format: `organizations/{org}/operations/{id}`
  late final pulumi.Output<String> operation;
  late final pulumi.Output<String> organizationId;

  /// The time at which the Archive Deployment was updated in milliseconds since the epoch.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [ArchiveDeployment].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ArchiveDeployment]. {@macro pulumi_apigee_v1_archive_deployment_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ArchiveDeployment(
    String name, {
    ArchiveDeploymentArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:apigee/v1:ArchiveDeployment',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['environmentId', 'organizationId'],
         ).merge(options),
       ) {
    createdAt = registerOutput<String>('createdAt');
    environmentId = registerOutput<String>('environmentId');
    gcsUri = registerOutput<String>('gcsUri');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    this.name = registerOutput<String>('name');
    operation = registerOutput<String>('operation');
    organizationId = registerOutput<String>('organizationId');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [ArchiveDeployment] resource.
  ArchiveDeployment.reference(String urn)
    : super(
        'google-native:apigee/v1:ArchiveDeployment',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createdAt = registerOutput<String>('createdAt');
    environmentId = registerOutput<String>('environmentId');
    gcsUri = registerOutput<String>('gcsUri');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    name = registerOutput<String>('name');
    operation = registerOutput<String>('operation');
    organizationId = registerOutput<String>('organizationId');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
