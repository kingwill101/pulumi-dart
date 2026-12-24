// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A YARN application created by a job. Application information is a subset of org.apache.hadoop.yarn.proto.YarnProtos.ApplicationReportProto.Beta Feature: This report is available for testing purposes only. It may be changed before final release.
class const YarnApplicationResponseDataprocV1beta2({
  /// The application name.
  required final pulumi.Input<String> name,

  /// The numerical progress of the application, from 1 to 100.
  required final pulumi.Input<double> progress,

  /// The application state.
  required final pulumi.Input<String> state,

  /// The HTTP URL of the ApplicationMaster, HistoryServer, or TimelineServer that provides application-specific information. The URL uses the internal hostname, and requires a proxy server for resolution and, possibly, access.
  required final pulumi.Input<String> trackingUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'progress': progress,
      'state': state,
      'trackingUrl': trackingUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      progress: pulumi.decodeInput(map['progress'], pulumi.decodeNumber),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      trackingUrl: pulumi.decodeInput(map['trackingUrl'], pulumi.decodeString),
    );
  }
}
