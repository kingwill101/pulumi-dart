import 'package:pulumi/pulumi.dart' as pulumi;

/// Docker Registry to use for this deployment. If `docker_repository` field is specified, this field will be automatically set as `ARTIFACT_REGISTRY`. If unspecified, it currently defaults to `CONTAINER_REGISTRY`. This field may be overridden by the backend for eligible deployments.
enum FunctionDockerRegistry(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dockerRegistryUnspecified("DOCKER_REGISTRY_UNSPECIFIED"),
  containerRegistry("CONTAINER_REGISTRY"),
  artifactRegistry("ARTIFACT_REGISTRY");

  static FunctionDockerRegistry fromValue(String value) => switch (value) {
    "DOCKER_REGISTRY_UNSPECIFIED" => .dockerRegistryUnspecified,
    "CONTAINER_REGISTRY" => .containerRegistry,
    "ARTIFACT_REGISTRY" => .artifactRegistry,
    _ => throw ArgumentError('Unknown FunctionDockerRegistry value: $value'),
  };
}
