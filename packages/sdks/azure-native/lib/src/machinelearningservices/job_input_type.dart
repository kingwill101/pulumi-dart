import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Specifies the type of job.
enum JobInputType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  literal("literal"),
  uriFile("uri_file"),
  uriFolder("uri_folder"),
  mltable("mltable"),
  customModel("custom_model"),
  mlflowModel("mlflow_model"),
  tritonModel("triton_model");

  static JobInputType fromValue(String value) => switch (value) {
    "literal" => .literal,
    "uri_file" => .uriFile,
    "uri_folder" => .uriFolder,
    "mltable" => .mltable,
    "custom_model" => .customModel,
    "mlflow_model" => .mlflowModel,
    "triton_model" => .tritonModel,
    _ => throw ArgumentError('Unknown JobInputType value: $value'),
  };
}
