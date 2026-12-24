import 'package:pulumi/pulumi.dart' as pulumi;

import 'data.dart';
import 'inner_data.dart';

/// {@template pulumi_index_resource_args_doc}
/// The set of arguments for Resource.
/// {@endtemplate}
/// {@macro pulumi_index_resource_args_doc}
class const ResourceArgs({
  required final pulumi.Input<Data> data,
  final pulumi.Input<List<InnerData>?>? dataList,

  /// A non plain input to compare against the plain inputs, as well as testing plain/non-plain nesting.
  final pulumi.Input<Data?>? nonPlainData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': pulumi.Input.mapInputValue<Data, Map<String, dynamic>>(
        data,
        (value) => value.toMap(),
      ),
      'dataList':
          ?pulumi.Input.mapOptionalInputValue<
            List<InnerData>,
            List<Map<String, dynamic>>
          >(
            dataList,
            (value) => pulumi.Input.encodeList<InnerData, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'nonPlainData':
          ?pulumi.Input.mapOptionalInputValue<Data, Map<String, dynamic>>(
            nonPlainData,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeObjectInput(map['data'], Data.fromMap),
      dataList: pulumi.decodeOptionalInput(
        map['dataList'],
        (value) => pulumi.decodeObjectList(value, InnerData.fromMap),
      ),
      nonPlainData: pulumi.decodeOptionalObjectInput(
        map['nonPlainData'],
        Data.fromMap,
      ),
    );
  }
}
