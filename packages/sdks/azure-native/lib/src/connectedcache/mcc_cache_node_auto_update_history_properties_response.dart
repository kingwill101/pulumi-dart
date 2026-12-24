// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mcc_cache_node_auto_update_info_response.dart';

/// Mcc cache node resource auto update history properties.
class const MccCacheNodeAutoUpdateHistoryPropertiesResponse({
  /// Cache node resource auto update history information.
  final pulumi.Input<List<MccCacheNodeAutoUpdateInfoResponse>?>?
  autoUpdateHistory,

  /// Mcc cache node resource Id.
  required final pulumi.Input<String> cacheNodeId,

  /// Mcc customer resource Id.
  required final pulumi.Input<String> customerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpdateHistory':
          ?pulumi.Input.mapOptionalInputValue<
            List<MccCacheNodeAutoUpdateInfoResponse>,
            List<Map<String, dynamic>>
          >(
            autoUpdateHistory,
            (value) =>
                pulumi.Input.encodeList<
                  MccCacheNodeAutoUpdateInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cacheNodeId': cacheNodeId,
      'customerId': customerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUpdateHistory: pulumi.decodeOptionalInput(
        map['autoUpdateHistory'],
        (value) => pulumi.decodeObjectList(
          value,
          MccCacheNodeAutoUpdateInfoResponse.fromMap,
        ),
      ),
      cacheNodeId: pulumi.decodeInput(map['cacheNodeId'], pulumi.decodeString),
      customerId: pulumi.decodeInput(map['customerId'], pulumi.decodeString),
    );
  }
}
