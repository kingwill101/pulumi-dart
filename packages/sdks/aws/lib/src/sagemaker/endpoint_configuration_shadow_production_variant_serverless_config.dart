// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointConfigurationShadowProductionVariantServerlessConfig({
  /// Maximum number of concurrent invocations your serverless endpoint can process. Valid values are between `1` and `200`.
  required final pulumi.Input<int> maxConcurrency,

  /// Memory size of your serverless endpoint. Valid values are in 1 GB increments: `1024` MB, `2048` MB, `3072` MB, `4096` MB, `5120` MB, or `6144` MB.
  required final pulumi.Input<int> memorySizeInMb,

  /// Amount of provisioned concurrency to allocate for the serverless endpoint. Should be less than or equal to `maxConcurrency`. Valid values are between `1` and `200`.
  final pulumi.Input<int?>? provisionedConcurrency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxConcurrency': maxConcurrency,
      'memorySizeInMb': memorySizeInMb,
      'provisionedConcurrency': ?provisionedConcurrency,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxConcurrency: pulumi.decodeInput(
        map['maxConcurrency'],
        pulumi.decodeInt,
      ),
      memorySizeInMb: pulumi.decodeInput(
        map['memorySizeInMb'],
        pulumi.decodeInt,
      ),
      provisionedConcurrency: pulumi.decodeOptionalInput(
        map['provisionedConcurrency'],
        pulumi.decodeInt,
      ),
    );
  }
}
