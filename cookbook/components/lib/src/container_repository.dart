import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_aws/ecr.dart' as aws_ecr;
import 'package:pulumi_gcp/artifactregistry.dart' as gcp_artifactregistry;

/// Provider-neutral contract for a container image repository.
abstract interface class ContainerRepository {
  pulumi.Output<String> get repositoryUrl;
}

class GcpContainerRepository extends pulumi.ComponentResource
    implements ContainerRepository {
  late final gcp_artifactregistry.Repository resource;
  @override
  late final pulumi.Output<String> repositoryUrl;

  GcpContainerRepository(
    String name, {
    required pulumi.Input<String> project,
    required pulumi.Input<String> location,
    required pulumi.Input<String> repositoryId,
    pulumi.Input<Map<String, String>>? labels,
    pulumi.ComponentResourceOptions? options,
  }) : super(
         'cookbook:gcp:ContainerRepository',
         name,
         const {},
         options ?? pulumi.ComponentResourceOptions(),
       ) {
    resource = gcp_artifactregistry.Repository(
      '$name-repository',
      args: gcp_artifactregistry.RepositoryArgs(
        project: project,
        location: location,
        repositoryId: repositoryId,
        format: 'DOCKER'.output(),
        labels: labels,
      ),
      options: pulumi.CustomResourceOptions(parent: this),
    );
    repositoryUrl = resource.registryUri;
    registerOutputs({'repositoryUrl': repositoryUrl});
  }
}

class AwsContainerRepository extends pulumi.ComponentResource
    implements ContainerRepository {
  late final aws_ecr.Repository resource;
  @override
  late final pulumi.Output<String> repositoryUrl;

  AwsContainerRepository(
    String name, {
    required pulumi.Input<String> repositoryName,
    pulumi.Input<String>? region,
    pulumi.Input<bool>? forceDelete,
    pulumi.Input<Map<String, String>>? tags,
    pulumi.ComponentResourceOptions? options,
  }) : super(
         'cookbook:aws:ContainerRepository',
         name,
         const {},
         options ?? pulumi.ComponentResourceOptions(),
       ) {
    resource = aws_ecr.Repository(
      '$name-repository',
      args: aws_ecr.RepositoryArgs(
        name: repositoryName,
        region: region,
        forceDelete: forceDelete ?? false.output(),
        imageTagMutability: 'MUTABLE'.output(),
        tags: tags,
      ),
      options: pulumi.CustomResourceOptions(parent: this),
    );
    repositoryUrl = resource.repositoryUrl;
    registerOutputs({'repositoryUrl': repositoryUrl});
  }
}
