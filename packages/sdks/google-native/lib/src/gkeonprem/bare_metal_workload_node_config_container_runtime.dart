import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies which container runtime will be used.
enum BareMetalWorkloadNodeConfigContainerRuntime(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  containerRuntimeUnspecified("CONTAINER_RUNTIME_UNSPECIFIED"),
  containerd("CONTAINERD");

  static BareMetalWorkloadNodeConfigContainerRuntime fromValue(String value) =>
      switch (value) {
        "CONTAINER_RUNTIME_UNSPECIFIED" => .containerRuntimeUnspecified,
        "CONTAINERD" => .containerd,
        _ => throw ArgumentError(
          'Unknown BareMetalWorkloadNodeConfigContainerRuntime value: $value',
        ),
      };
}
