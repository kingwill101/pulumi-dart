// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Protected item dynamic memory config.
class const ProtectedItemDynamicMemoryConfigResponse({
  /// Gets or sets maximum memory in MB.
  required final pulumi.Input<double> maximumMemoryInMegaBytes,

  /// Gets or sets minimum memory in MB.
  required final pulumi.Input<double> minimumMemoryInMegaBytes,

  /// Gets or sets target memory buffer in %.
  required final pulumi.Input<int> targetMemoryBufferPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maximumMemoryInMegaBytes': maximumMemoryInMegaBytes,
      'minimumMemoryInMegaBytes': minimumMemoryInMegaBytes,
      'targetMemoryBufferPercentage': targetMemoryBufferPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximumMemoryInMegaBytes: pulumi.decodeInput(
        map['maximumMemoryInMegaBytes'],
        pulumi.decodeNumber,
      ),
      minimumMemoryInMegaBytes: pulumi.decodeInput(
        map['minimumMemoryInMegaBytes'],
        pulumi.decodeNumber,
      ),
      targetMemoryBufferPercentage: pulumi.decodeInput(
        map['targetMemoryBufferPercentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
