import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of resource for which this commitment applies. Possible values are VCPU, MEMORY, LOCAL_SSD, and ACCELERATOR.
enum ResourceCommitmentTypeComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  accelerator("ACCELERATOR"),
  localSsd("LOCAL_SSD"),
  memory("MEMORY"),
  unspecified("UNSPECIFIED"),
  vcpu("VCPU");

  static ResourceCommitmentTypeComputeBeta fromValue(String value) =>
      switch (value) {
        "ACCELERATOR" => .accelerator,
        "LOCAL_SSD" => .localSsd,
        "MEMORY" => .memory,
        "UNSPECIFIED" => .unspecified,
        "VCPU" => .vcpu,
        _ => throw ArgumentError(
          'Unknown ResourceCommitmentTypeComputeBeta value: $value',
        ),
      };
}
