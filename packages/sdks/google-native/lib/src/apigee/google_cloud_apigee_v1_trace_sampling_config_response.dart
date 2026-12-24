// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// TraceSamplingConfig represents the detail settings of distributed tracing. Only the fields that are defined in the distributed trace configuration can be overridden using the distribute trace configuration override APIs.
class const GoogleCloudApigeeV1TraceSamplingConfigResponse({
  /// Sampler of distributed tracing. OFF is the default value.
  required final pulumi.Input<String> sampler,

  /// Field sampling rate. This value is only applicable when using the PROBABILITY sampler. The supported values are &gt; 0 and &lt;= 0.5.
  required final pulumi.Input<double> samplingRate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sampler': sampler, 'samplingRate': samplingRate};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sampler: pulumi.decodeInput(map['sampler'], pulumi.decodeString),
      samplingRate: pulumi.decodeInput(
        map['samplingRate'],
        pulumi.decodeNumber,
      ),
    );
  }
}
