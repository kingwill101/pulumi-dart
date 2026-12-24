import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Specifies the type of job.
enum JobOutputType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  uriFile("uri_file"),
  uriFolder("uri_folder"),
  mltable("mltable"),
  customModel("custom_model"),
  mlflowModel("mlflow_model"),
  tritonModel("triton_model");

  static JobOutputType fromValue(String value) => switch (value) {
    "uri_file" => .uriFile,
    "uri_folder" => .uriFolder,
    "mltable" => .mltable,
    "custom_model" => .customModel,
    "mlflow_model" => .mlflowModel,
    "triton_model" => .tritonModel,
    _ => throw ArgumentError('Unknown JobOutputType value: $value'),
  };
}
