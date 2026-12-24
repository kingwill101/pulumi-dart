// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dev_tool_portal_feature_detail.dart';

/// Settings for Dev Tool Portal
class const DevToolPortalFeatureSettings({
  /// Detail of Accelerator plugin
  final pulumi.Input<DevToolPortalFeatureDetail?>? applicationAccelerator,

  /// Detail of App Live View plugin
  final pulumi.Input<DevToolPortalFeatureDetail?>? applicationLiveView,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationAccelerator':
          ?pulumi.Input.mapOptionalInputValue<
            DevToolPortalFeatureDetail,
            Map<String, dynamic>
          >(applicationAccelerator, (value) => value.toMap()),
      'applicationLiveView':
          ?pulumi.Input.mapOptionalInputValue<
            DevToolPortalFeatureDetail,
            Map<String, dynamic>
          >(applicationLiveView, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationAccelerator: pulumi.decodeOptionalObjectInput(
        map['applicationAccelerator'],
        DevToolPortalFeatureDetail.fromMap,
      ),
      applicationLiveView: pulumi.decodeOptionalObjectInput(
        map['applicationLiveView'],
        DevToolPortalFeatureDetail.fromMap,
      ),
    );
  }
}
