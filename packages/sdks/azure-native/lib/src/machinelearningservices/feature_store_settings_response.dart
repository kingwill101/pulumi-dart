// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_runtime_dto_response.dart';

class const FeatureStoreSettingsResponse({
  final pulumi.Input<ComputeRuntimeDtoResponse?>? computeRuntime,
  final pulumi.Input<String?>? offlineStoreConnectionName,
  final pulumi.Input<String?>? onlineStoreConnectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeRuntime':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeRuntimeDtoResponse,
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
        ComputeRuntimeDtoResponse.fromMap,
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
