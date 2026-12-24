import 'package:pulumi/pulumi.dart' as pulumi;

import 'data.dart';

/// {@template pulumi_index_resource_args_doc}
/// The set of arguments for Resource.
/// {@endtemplate}
/// {@macro pulumi_index_resource_args_doc}
class const ResourceArgs({
  required final pulumi.Input<String> private,
  required final pulumi.Input<List<String>> privateArray,
  required final pulumi.Input<Data> privateData,
  required final pulumi.Input<List<Data>> privateDataArray,
  required final pulumi.Input<Map<String, Data>> privateDataMap,
  required final pulumi.Input<Map<String, String>> privateMap,
  required final pulumi.Input<String> public,
  required final pulumi.Input<Data> publicData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'private': private,
      'privateArray': privateArray,
      'privateData': pulumi.Input.mapInputValue<Data, Map<String, dynamic>>(
        privateData,
        (value) => value.toMap(),
      ),
      'privateDataArray':
          pulumi.Input.mapInputValue<List<Data>, List<Map<String, dynamic>>>(
            privateDataArray,
            (value) => pulumi.Input.encodeList<Data, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'privateDataMap':
          pulumi.Input.mapInputValue<
            Map<String, Data>,
            Map<String, Map<String, dynamic>>
          >(
            privateDataMap,
            (value) => pulumi.Input.encodeMapValues<Data, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'privateMap': privateMap,
      'public': public,
      'publicData': pulumi.Input.mapInputValue<Data, Map<String, dynamic>>(
        publicData,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      private: pulumi.decodeInput(map['private'], pulumi.decodeString),
      privateArray: pulumi.decodeInput(
        map['privateArray'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateData: pulumi.decodeObjectInput(map['privateData'], Data.fromMap),
      privateDataArray: pulumi.decodeInput(
        map['privateDataArray'],
        (value) => pulumi.decodeObjectList(value, Data.fromMap),
      ),
      privateDataMap: pulumi.decodeInput(
        map['privateDataMap'],
        (value) => pulumi.decodeObjectMap(value, Data.fromMap),
      ),
      privateMap: pulumi.decodeInput(
        map['privateMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      public: pulumi.decodeInput(map['public'], pulumi.decodeString),
      publicData: pulumi.decodeObjectInput(map['publicData'], Data.fromMap),
    );
  }
}
