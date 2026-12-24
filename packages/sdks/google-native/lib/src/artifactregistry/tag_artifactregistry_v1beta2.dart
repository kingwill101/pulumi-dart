import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_artifactregistry_v1beta2_args.dart';

/// Creates a tag.
class TagArtifactregistryV1beta2 extends pulumi.CustomResource {
  late final pulumi.Output<String> location;

  /// The name of the tag, for example: "projects/p1/locations/us-central1/repositories/repo1/packages/pkg1/tags/tag1". If the package part contains slashes, the slashes are escaped. The tag part can only have characters in [a-zA-Z0-9\-._~:@], anything else must be URL encoded.
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> packageId;
  late final pulumi.Output<String> project;
  late final pulumi.Output<String> repositoryId;

  /// The tag id to use for this repository.
  late final pulumi.Output<String?> tagId;

  /// The name of the version the tag refers to, for example: "projects/p1/locations/us-central1/repositories/repo1/packages/pkg1/versions/sha256:5243811" If the package or version ID parts contain slashes, the slashes are escaped.
  late final pulumi.Output<String> version;

  /// Creates a new [TagArtifactregistryV1beta2].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [TagArtifactregistryV1beta2]. {@macro pulumi_artifactregistry_v1beta2_tag_artifactregistry_v1beta2_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  TagArtifactregistryV1beta2(
    String name, {
    TagArtifactregistryV1beta2Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:artifactregistry/v1beta2:Tag',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: [
             'location',
             'packageId',
             'project',
             'repositoryId',
           ],
         ).merge(options),
       ) {
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    packageId = registerOutput<String>('packageId');
    project = registerOutput<String>('project');
    repositoryId = registerOutput<String>('repositoryId');
    tagId = registerOutput<String?>('tagId');
    version = registerOutput<String>('version');
  }

  /// Creates a typed reference to an existing [TagArtifactregistryV1beta2] resource.
  TagArtifactregistryV1beta2.reference(String urn)
    : super(
        'google-native:artifactregistry/v1beta2:Tag',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    packageId = registerOutput<String>('packageId');
    project = registerOutput<String>('project');
    repositoryId = registerOutput<String>('repositoryId');
    tagId = registerOutput<String?>('tagId');
    version = registerOutput<String>('version');
  }
}
