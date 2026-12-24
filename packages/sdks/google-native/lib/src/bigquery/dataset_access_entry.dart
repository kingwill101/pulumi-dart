// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_access_entry_target_types_item.dart';
import 'dataset_reference.dart';

class const DatasetAccessEntry({
  /// [Required] The dataset this entry applies to.
  final pulumi.Input<DatasetReference?>? dataset,
  final pulumi.Input<List<DatasetAccessEntryTargetTypesItem>?>? targetTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetReference,
            Map<String, dynamic>
          >(dataset, (value) => value.toMap()),
      'targetTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatasetAccessEntryTargetTypesItem>,
            List<String>
          >(
            targetTypes,
            (value) =>
                pulumi.Input.encodeList<
                  DatasetAccessEntryTargetTypesItem,
                  String
                >(value, (value) => value.wireValue),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeOptionalObjectInput(
        map['dataset'],
        DatasetReference.fromMap,
      ),
      targetTypes: pulumi.decodeOptionalInput(
        map['targetTypes'],
        (value) => pulumi.decodeEnumList(
          value,
          DatasetAccessEntryTargetTypesItem.fromValue,
        ),
      ),
    );
  }
}
