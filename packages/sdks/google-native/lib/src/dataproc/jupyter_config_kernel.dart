import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Kernel
enum JupyterConfigKernel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  kernelUnspecified("KERNEL_UNSPECIFIED"),
  python("PYTHON"),
  scala("SCALA");

  static JupyterConfigKernel fromValue(String value) => switch (value) {
    "KERNEL_UNSPECIFIED" => .kernelUnspecified,
    "PYTHON" => .python,
    "SCALA" => .scala,
    _ => throw ArgumentError('Unknown JupyterConfigKernel value: $value'),
  };
}
