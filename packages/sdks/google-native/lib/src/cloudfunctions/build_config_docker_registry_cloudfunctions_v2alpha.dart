import 'package:pulumi/pulumi.dart' as pulumi;

/// Docker Registry to use for this deployment. This configuration is only applicable to 1st Gen functions, 2nd Gen functions can only use Artifact Registry. If `docker_repository` field is specified, this field will be automatically set as `ARTIFACT_REGISTRY`. If unspecified, it currently defaults to `CONTAINER_REGISTRY`. This field may be overridden by the backend for eligible deployments.
enum BuildConfigDockerRegistryCloudfunctionsV2alpha(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  dockerRegistryUnspecified("DOCKER_REGISTRY_UNSPECIFIED"),
  containerRegistry("CONTAINER_REGISTRY"),
  artifactRegistry("ARTIFACT_REGISTRY");

  static BuildConfigDockerRegistryCloudfunctionsV2alpha fromValue(
    String value,
  ) => switch (value) {
    "DOCKER_REGISTRY_UNSPECIFIED" => .dockerRegistryUnspecified,
    "CONTAINER_REGISTRY" => .containerRegistry,
    "ARTIFACT_REGISTRY" => .artifactRegistry,
    _ => throw ArgumentError(
      'Unknown BuildConfigDockerRegistryCloudfunctionsV2alpha value: $value',
    ),
  };
}
