// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_refresh_volume.dart';

class const PoolRefresh({
  /// Configures the refresh settings for individual volumes within the storage pool.
  final pulumi.Input<PoolRefreshVolume?>? volume,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'volume':
          ?pulumi.Input.mapOptionalInputValue<
            PoolRefreshVolume,
            Map<String, dynamic>
          >(volume, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      volume: pulumi.decodeOptionalObjectInput(
        map['volume'],
        PoolRefreshVolume.fromMap,
      ),
    );
  }
}
