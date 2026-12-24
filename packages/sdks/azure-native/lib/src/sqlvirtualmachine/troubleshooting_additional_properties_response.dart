// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'unhealthy_replica_info_response.dart';

/// SQL VM Troubleshooting additional properties.
class const TroubleshootingAdditionalPropertiesResponse({
  /// The unhealthy replica information
  final pulumi.Input<UnhealthyReplicaInfoResponse?>? unhealthyReplicaInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'unhealthyReplicaInfo':
          ?pulumi.Input.mapOptionalInputValue<
            UnhealthyReplicaInfoResponse,
            Map<String, dynamic>
          >(unhealthyReplicaInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      unhealthyReplicaInfo: pulumi.decodeOptionalObjectInput(
        map['unhealthyReplicaInfo'],
        UnhealthyReplicaInfoResponse.fromMap,
      ),
    );
  }
}
