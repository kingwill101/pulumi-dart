// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_runtime_dto.dart';

class const FeatureStoreSettings({
  final pulumi.Input<ComputeRuntimeDto?>? computeRuntime,
  final pulumi.Input<String?>? offlineStoreConnectionName,
  final pulumi.Input<String?>? onlineStoreConnectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeRuntime':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeRuntimeDto,
            Map<String, dynamic>
          >(computeRuntime, (value) => value.toMap()),
      'offlineStoreConnectionName': ?offlineStoreConnectionName,
      'onlineStoreConnectionName': ?onlineStoreConnectionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeRuntime: pulumi.decodeOptionalObjectInput(
        map['computeRuntime'],
        ComputeRuntimeDto.fromMap,
      ),
      offlineStoreConnectionName: pulumi.decodeOptionalInput(
        map['offlineStoreConnectionName'],
        pulumi.decodeString,
      ),
      onlineStoreConnectionName: pulumi.decodeOptionalInput(
        map['onlineStoreConnectionName'],
        pulumi.decodeString,
      ),
    );
  }
}
