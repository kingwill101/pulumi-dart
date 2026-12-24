// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dash_config_segment_reference_scheme.dart';

/// `DASH` manifest configuration.
class const DashConfig({
  /// The segment reference scheme for a `DASH` manifest. The default is `SEGMENT_LIST`.
  final pulumi.Input<DashConfigSegmentReferenceScheme?>? segmentReferenceScheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'segmentReferenceScheme':
          ?pulumi.Input.mapOptionalInputValue<
            DashConfigSegmentReferenceScheme,
            String
          >(segmentReferenceScheme, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      segmentReferenceScheme: pulumi.decodeEnumOptionalInput(
        map['segmentReferenceScheme'],
        DashConfigSegmentReferenceScheme.fromValue,
      ),
    );
  }
}
