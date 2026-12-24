// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobTemplateConfigMuxStreamSegmentSettings({
  /// Duration of the segments in seconds. The default is `6.0s`.
  final pulumi.Input<String?>? segmentDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'segmentDuration': ?segmentDuration};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      segmentDuration: pulumi.decodeOptionalInput(
        map['segmentDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
