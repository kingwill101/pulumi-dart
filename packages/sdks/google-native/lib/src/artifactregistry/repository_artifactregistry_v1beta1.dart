import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_artifactregistry_v1beta1_args.dart';

/// Creates a repository. The returned Operation will finish once the repository has been created. Its response will be the created Repository.
class RepositoryArtifactregistryV1beta1 extends pulumi.CustomResource {
  /// The time when the repository was created.
  late final pulumi.Output<String> createTime;

  /// The user-provided description of the repository.
  late final pulumi.Output<String> description;

  /// Optional. The format of packages that are stored in the repository.
  late final pulumi.Output<String> format;

  /// The Cloud KMS resource name of the customer managed encryption key that's used to encrypt the contents of the Repository. Has the form: `projects/my-project/locations/my-region/keyRings/my-kr/cryptoKeys/my-key`. This value may not be changed after the Repository has been created.
  late final pulumi.Output<String> kmsKeyName;

  /// Labels with user-defined metadata. This field may contain up to 64 entries. Label keys and values may be no longer than 63 characters. Label keys must begin with a lowercase letter and may only contain lowercase letters, numeric characters, underscores, and dashes.
  late final pulumi.Output<Map<String, String>> labels;
  late final pulumi.Output<String> location;

  /// The name of the repository, for example: `projects/p1/locations/us-central1/repositories/repo1`.
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// Required. The repository id to use for this repository.
  late final pulumi.Output<String> repositoryId;

  /// If set, the repository satisfies physical zone separation.
  late final pulumi.Output<bool> satisfiesPzs;

  /// The size, in bytes, of all artifact storage in this repository. Repositories that are generally available or in public preview use this to calculate storage costs.
  late final pulumi.Output<String> sizeBytes;

  /// The time when the repository was last updated.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [RepositoryArtifactregistryV1beta1].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [RepositoryArtifactregistryV1beta1]. {@macro pulumi_artifactregistry_v1beta1_repository_artifactregistry_v1beta1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  RepositoryArtifactregistryV1beta1(
    String name, {
    RepositoryArtifactregistryV1beta1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:artifactregistry/v1beta1:Repository',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['location', 'project', 'repositoryId'],
         ).merge(options),
       ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    format = registerOutput<String>('format');
    kmsKeyName = registerOutput<String>('kmsKeyName');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    repositoryId = registerOutput<String>('repositoryId');
    satisfiesPzs = registerOutput<bool>('satisfiesPzs');
    sizeBytes = registerOutput<String>('sizeBytes');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [RepositoryArtifactregistryV1beta1] resource.
  RepositoryArtifactregistryV1beta1.reference(String urn)
    : super(
        'google-native:artifactregistry/v1beta1:Repository',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    format = registerOutput<String>('format');
    kmsKeyName = registerOutput<String>('kmsKeyName');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    repositoryId = registerOutput<String>('repositoryId');
    satisfiesPzs = registerOutput<bool>('satisfiesPzs');
    sizeBytes = registerOutput<String>('sizeBytes');
    updateTime = registerOutput<String>('updateTime');
  }
}
