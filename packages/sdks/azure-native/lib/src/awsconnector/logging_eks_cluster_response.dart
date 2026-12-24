// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_setup_response.dart';

/// Definition of Logging
class const LoggingEksClusterResponse({
  /// &lt;p&gt;The cluster control plane logging configuration for your cluster.&lt;/p&gt;
  final pulumi.Input<List<LogSetupResponse>?>? clusterLogging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterLogging':
          ?pulumi.Input.mapOptionalInputValue<
            List<LogSetupResponse>,
            List<Map<String, dynamic>>
          >(
            clusterLogging,
            (value) =>
                pulumi.Input.encodeList<LogSetupResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterLogging: pulumi.decodeOptionalInput(
        map['clusterLogging'],
        (value) => pulumi.decodeObjectList(value, LogSetupResponse.fromMap),
      ),
    );
  }
}
