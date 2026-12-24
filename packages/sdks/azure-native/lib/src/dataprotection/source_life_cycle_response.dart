// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'absolute_delete_option_response.dart';
import 'data_store_info_base_response.dart';
import 'target_copy_setting_response.dart';

/// Source LifeCycle
class const SourceLifeCycleResponse({
  /// Delete Option
  required final pulumi.Input<AbsoluteDeleteOptionResponse> deleteAfter,

  /// DataStoreInfo base
  required final pulumi.Input<DataStoreInfoBaseResponse> sourceDataStore,
  final pulumi.Input<List<TargetCopySettingResponse>?>?
  targetDataStoreCopySettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteAfter':
          pulumi.Input.mapInputValue<
            AbsoluteDeleteOptionResponse,
            Map<String, dynamic>
          >(deleteAfter, (value) => value.toMap()),
      'sourceDataStore':
          pulumi.Input.mapInputValue<
            DataStoreInfoBaseResponse,
            Map<String, dynamic>
          >(sourceDataStore, (value) => value.toMap()),
      'targetDataStoreCopySettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetCopySettingResponse>,
            List<Map<String, dynamic>>
          >(
            targetDataStoreCopySettings,
            (value) =>
                pulumi.Input.encodeList<
                  TargetCopySettingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteAfter: pulumi.decodeObjectInput(
        map['deleteAfter'],
        AbsoluteDeleteOptionResponse.fromMap,
      ),
      sourceDataStore: pulumi.decodeObjectInput(
        map['sourceDataStore'],
        DataStoreInfoBaseResponse.fromMap,
      ),
      targetDataStoreCopySettings: pulumi.decodeOptionalInput(
        map['targetDataStoreCopySettings'],
        (value) =>
            pulumi.decodeObjectList(value, TargetCopySettingResponse.fromMap),
      ),
    );
  }
}
