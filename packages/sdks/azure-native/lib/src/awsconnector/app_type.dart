import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of app.
enum AppType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  canvas("Canvas"),
  jupyterServer("JupyterServer"),
  kernelGateway("KernelGateway"),
  rSessionGateway("RSessionGateway"),
  rStudioServerPro("RStudioServerPro");

  static AppType fromValue(String value) => switch (value) {
    "Canvas" => .canvas,
    "JupyterServer" => .jupyterServer,
    "KernelGateway" => .kernelGateway,
    "RSessionGateway" => .rSessionGateway,
    "RStudioServerPro" => .rStudioServerPro,
    _ => throw ArgumentError('Unknown AppType value: $value'),
  };
}
