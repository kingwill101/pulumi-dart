import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of resource for which this commitment applies. Possible values are VCPU, MEMORY, LOCAL_SSD, and ACCELERATOR.
enum ResourceCommitmentTypeComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  accelerator("ACCELERATOR"),
  localSsd("LOCAL_SSD"),
  memory("MEMORY"),
  unspecified("UNSPECIFIED"),
  vcpu("VCPU");

  static ResourceCommitmentTypeComputeV1 fromValue(String value) =>
      switch (value) {
        "ACCELERATOR" => .accelerator,
        "LOCAL_SSD" => .localSsd,
        "MEMORY" => .memory,
        "UNSPECIFIED" => .unspecified,
        "VCPU" => .vcpu,
        _ => throw ArgumentError(
          'Unknown ResourceCommitmentTypeComputeV1 value: $value',
        ),
      };
}
