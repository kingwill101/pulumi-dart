import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Kernel Type of the notebook.
enum GoogleCloudDataplexV1ContentNotebookKernelType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  kernelTypeUnspecified("KERNEL_TYPE_UNSPECIFIED"),
  python3("PYTHON3");

  static GoogleCloudDataplexV1ContentNotebookKernelType fromValue(
    String value,
  ) => switch (value) {
    "KERNEL_TYPE_UNSPECIFIED" => .kernelTypeUnspecified,
    "PYTHON3" => .python3,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDataplexV1ContentNotebookKernelType value: $value',
    ),
  };
}
