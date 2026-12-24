// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// `DASH` manifest configuration.
class const DashConfigResponse({
  /// The segment reference scheme for a `DASH` manifest. The default is `SEGMENT_LIST`.
  required final pulumi.Input<String> segmentReferenceScheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'segmentReferenceScheme': segmentReferenceScheme};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      segmentReferenceScheme: pulumi.decodeInput(
        map['segmentReferenceScheme'],
        pulumi.decodeString,
      ),
    );
  }
}
