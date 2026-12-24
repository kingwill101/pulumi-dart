import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Specifies the machine types, the number of replicas for workers and parameter servers.
enum GoogleCloudMlV1TrainingInputScaleTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("BASIC"),
  standard1("STANDARD_1"),
  premium1("PREMIUM_1"),
  basicGpu("BASIC_GPU"),
  basicTpu("BASIC_TPU"),
  custom("CUSTOM");

  static GoogleCloudMlV1TrainingInputScaleTier fromValue(String value) =>
      switch (value) {
        "BASIC" => .basic,
        "STANDARD_1" => .standard1,
        "PREMIUM_1" => .premium1,
        "BASIC_GPU" => .basicGpu,
        "BASIC_TPU" => .basicTpu,
        "CUSTOM" => .custom,
        _ => throw ArgumentError(
          'Unknown GoogleCloudMlV1TrainingInputScaleTier value: $value',
        ),
      };
}
