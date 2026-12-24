import 'package:pulumi/pulumi.dart' as pulumi;

/// One of the publicly available Docker repositories supported by Artifact Registry.
enum DockerRepositoryPublicRepository(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  publicRepositoryUnspecified("PUBLIC_REPOSITORY_UNSPECIFIED"),
  dockerHub("DOCKER_HUB");

  static DockerRepositoryPublicRepository fromValue(String value) =>
      switch (value) {
        "PUBLIC_REPOSITORY_UNSPECIFIED" => .publicRepositoryUnspecified,
        "DOCKER_HUB" => .dockerHub,
        _ => throw ArgumentError(
          'Unknown DockerRepositoryPublicRepository value: $value',
        ),
      };
}
