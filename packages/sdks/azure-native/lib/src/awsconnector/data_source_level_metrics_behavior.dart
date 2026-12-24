import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum DataSourceLevelMetricsBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fULLREQUESTDATASOURCEMETRICS("FULL_REQUEST_DATA_SOURCE_METRICS"),
  pERDATASOURCEMETRICS("PER_DATA_SOURCE_METRICS");

  static DataSourceLevelMetricsBehavior fromValue(String value) =>
      switch (value) {
        "FULL_REQUEST_DATA_SOURCE_METRICS" => .fULLREQUESTDATASOURCEMETRICS,
        "PER_DATA_SOURCE_METRICS" => .pERDATASOURCEMETRICS,
        _ => throw ArgumentError(
          'Unknown DataSourceLevelMetricsBehavior value: $value',
        ),
      };
}
