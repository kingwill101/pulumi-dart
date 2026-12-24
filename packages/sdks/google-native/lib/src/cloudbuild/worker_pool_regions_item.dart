import 'package:pulumi/pulumi.dart' as pulumi;

enum WorkerPoolRegionsItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  regionUnspecified("REGION_UNSPECIFIED"),
  usCentral1("us-central1"),
  usWest1("us-west1"),
  usEast1("us-east1"),
  usEast4("us-east4");

  static WorkerPoolRegionsItem fromValue(String value) => switch (value) {
    "REGION_UNSPECIFIED" => .regionUnspecified,
    "us-central1" => .usCentral1,
    "us-west1" => .usWest1,
    "us-east1" => .usEast1,
    "us-east4" => .usEast4,
    _ => throw ArgumentError('Unknown WorkerPoolRegionsItem value: $value'),
  };
}
