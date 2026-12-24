// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'absolute_delete_option.dart';
import 'data_store_info_base.dart';
import 'target_copy_setting.dart';

/// Source LifeCycle
class const SourceLifeCycle({
  /// Delete Option
  required final pulumi.Input<AbsoluteDeleteOption> deleteAfter,

  /// DataStoreInfo base
  required final pulumi.Input<DataStoreInfoBase> sourceDataStore,
  final pulumi.Input<List<TargetCopySetting>?>? targetDataStoreCopySettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteAfter':
          pulumi.Input.mapInputValue<
            AbsoluteDeleteOption,
            Map<String, dynamic>
          >(deleteAfter, (value) => value.toMap()),
      'sourceDataStore':
          pulumi.Input.mapInputValue<DataStoreInfoBase, Map<String, dynamic>>(
            sourceDataStore,
            (value) => value.toMap(),
          ),
      'targetDataStoreCopySettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetCopySetting>,
            List<Map<String, dynamic>>
          >(
            targetDataStoreCopySettings,
            (value) =>
                pulumi.Input.encodeList<
                  TargetCopySetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteAfter: pulumi.decodeObjectInput(
        map['deleteAfter'],
        AbsoluteDeleteOption.fromMap,
      ),
      sourceDataStore: pulumi.decodeObjectInput(
        map['sourceDataStore'],
        DataStoreInfoBase.fromMap,
      ),
      targetDataStoreCopySettings: pulumi.decodeOptionalInput(
        map['targetDataStoreCopySettings'],
        (value) => pulumi.decodeObjectList(value, TargetCopySetting.fromMap),
      ),
    );
  }
}
