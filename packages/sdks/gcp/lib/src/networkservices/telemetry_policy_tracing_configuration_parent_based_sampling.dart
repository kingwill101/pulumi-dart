// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TelemetryPolicyTracingConfigurationParentBasedSampling({
  /// Provides a master switch to respect a sampled bit in incoming traceparentID headers. Default is false.
  final pulumi.Input<bool?>? enabled,

  /// Specifies the sampling rate to use when the sampled bit is set in the incoming traceparentID header.
  final pulumi.Input<double?>? samplingRate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'samplingRate': ?samplingRate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      samplingRate: pulumi.decodeOptionalInput(
        map['samplingRate'],
        pulumi.decodeNumber,
      ),
    );
  }
}
