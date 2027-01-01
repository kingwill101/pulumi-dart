import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_docker_build/index.dart' as docker_build;

/// Builds and pushes an application image as part of the Pulumi deployment.
///
/// The digest is exposed separately from the mutable tag so compute services
/// receive a new deployment whenever the image contents change.
class ContainerImage extends pulumi.ComponentResource {
  late final pulumi.Output<String> imageName;
  late final pulumi.Output<String> imageReference;
  late final pulumi.Output<String> repoDigest;

  ContainerImage(
    String name, {
    required pulumi.Input<String> imageName,
    required pulumi.Input<String> context,
    required pulumi.Input<String> dockerfile,
    required pulumi.Input<String> registryServer,
    required pulumi.Input<String> registryUsername,
    required pulumi.Input<String> registryPassword,
    pulumi.Input<bool>? buildOnPreview,
    pulumi.ComponentResourceOptions? options,
  }) : super(
         'cookbook:container:Image',
         name,
         const {},
         options ?? pulumi.ComponentResourceOptions(),
       ) {
    final image = docker_build.Image(
      '$name-build',
      args: docker_build.ImageArgs(
        context: docker_build.BuildContext(location: context).output(),
        dockerfile: docker_build.Dockerfile(location: dockerfile).output(),
        buildOnPreview: buildOnPreview ?? false.output(),
        platforms: [docker_build.Platform.valueLinuxAmd64].output(),
        // The provider's automatic registry export can be empty when the
        // repository name is still an unknown Pulumi output during preview.
        // Declare the registry export explicitly so BuildKit always receives
        // a concrete image name to push.
        push: false.output(),
        exports: [
          docker_build.Export(
            registry: docker_build.ExportRegistry(
              names: imageName.toOutput().apply((name) => [name]),
            ).output(),
          ),
        ].output(),
        registries: [
          docker_build.Registry(
            address: registryServer,
            password: pulumi.secret(registryPassword),
            username: registryUsername,
          ),
        ].output(),
        tags: imageName.toOutput().apply((name) => [name]),
      ),
      options: pulumi.CustomResourceOptions(parent: this, version: '0.0.22'),
    );

    this.imageName = imageName.toOutput();
    repoDigest = image.ref;
    imageReference = repoDigest;
    registerOutputs({
      'imageName': this.imageName,
      'imageReference': imageReference,
      'repoDigest': repoDigest,
    });
  }
}
