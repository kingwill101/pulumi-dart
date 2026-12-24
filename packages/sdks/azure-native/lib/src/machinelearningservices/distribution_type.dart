import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Specifies the type of distribution framework.
enum DistributionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pyTorch("PyTorch"),
  tensorFlow("TensorFlow"),
  mpi("Mpi");

  static DistributionType fromValue(String value) => switch (value) {
    "PyTorch" => .pyTorch,
    "TensorFlow" => .tensorFlow,
    "Mpi" => .mpi,
    _ => throw ArgumentError('Unknown DistributionType value: $value'),
  };
}
