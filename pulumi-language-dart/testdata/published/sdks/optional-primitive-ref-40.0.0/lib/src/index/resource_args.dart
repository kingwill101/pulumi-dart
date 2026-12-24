import 'package:pulumi/pulumi.dart' as pulumi;

import 'data.dart';

/// {@template pulumi_index_resource_args_doc}
/// The set of arguments for Resource.
/// {@endtemplate}
/// {@macro pulumi_index_resource_args_doc}
class const ResourceArgs({
  required final pulumi.Input<Data> data,
  final pulumi.Input<List<Data>?>? dataList,
  final pulumi.Input<Data?>? optionalData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': pulumi.Input.mapInputValue<Data, Map<String, dynamic>>(
        data,
        (value) => value.toMap(),
      ),
      'dataList':
          ?pulumi.Input.mapOptionalInputValue<
            List<Data>,
            List<Map<String, dynamic>>
          >(
            dataList,
            (value) => pulumi.Input.encodeList<Data, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'optionalData':
          ?pulumi.Input.mapOptionalInputValue<Data, Map<String, dynamic>>(
            optionalData,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeObjectInput(map['data'], Data.fromMap),
      dataList: pulumi.decodeOptionalInput(
        map['dataList'],
        (value) => pulumi.decodeObjectList(value, Data.fromMap),
      ),
      optionalData: pulumi.decodeOptionalObjectInput(
        map['optionalData'],
        Data.fromMap,
      ),
    );
  }
}
