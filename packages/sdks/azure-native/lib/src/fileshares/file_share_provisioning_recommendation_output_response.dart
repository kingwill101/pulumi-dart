// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// File share provisioning parameters recommendation API result.
class const FileShareProvisioningRecommendationOutputResponse({
  /// Redundancy options for the share.
  required final pulumi.Input<List<String>> availableRedundancyOptions,

  /// The recommended value of provisioned IO / sec of the share.
  required final pulumi.Input<int> provisionedIOPerSec,

  /// The recommended value of provisioned throughput / sec of the share.
  required final pulumi.Input<int> provisionedThroughputMiBPerSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableRedundancyOptions': availableRedundancyOptions,
      'provisionedIOPerSec': provisionedIOPerSec,
      'provisionedThroughputMiBPerSec': provisionedThroughputMiBPerSec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableRedundancyOptions: pulumi.decodeInput(
        map['availableRedundancyOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisionedIOPerSec: pulumi.decodeInput(
        map['provisionedIOPerSec'],
        pulumi.decodeInt,
      ),
      provisionedThroughputMiBPerSec: pulumi.decodeInput(
        map['provisionedThroughputMiBPerSec'],
        pulumi.decodeInt,
      ),
    );
  }
}
