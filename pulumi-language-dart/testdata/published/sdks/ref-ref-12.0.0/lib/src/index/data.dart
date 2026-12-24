import 'package:pulumi/pulumi.dart' as pulumi;

import 'inner_data.dart';

class const Data({
  required final pulumi.Input<List<bool>> boolArray,
  required final pulumi.Input<bool> boolean,
  required final pulumi.Input<double> float,
  required final pulumi.Input<InnerData> innerData,
  final pulumi.Input<List<InnerData>?>? innerDataList,
  required final pulumi.Input<int> integer,
  final pulumi.Input<InnerData?>? optionalInner,
  required final pulumi.Input<String> string_,
  required final pulumi.Input<Map<String, String>> stringMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boolArray': boolArray,
      'boolean': boolean,
      'float': float,
      'innerData': pulumi.Input.mapInputValue<InnerData, Map<String, dynamic>>(
        innerData,
        (value) => value.toMap(),
      ),
      'innerDataList':
          ?pulumi.Input.mapOptionalInputValue<
            List<InnerData>,
            List<Map<String, dynamic>>
          >(
            innerDataList,
            (value) => pulumi.Input.encodeList<InnerData, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'integer': integer,
      'optionalInner':
          ?pulumi.Input.mapOptionalInputValue<InnerData, Map<String, dynamic>>(
            optionalInner,
            (value) => value.toMap(),
          ),
      'string': string_,
      'stringMap': stringMap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boolArray: pulumi.decodeInput(
        map['boolArray'],
        (value) => pulumi.decodeList(value, pulumi.decodeBool),
      ),
      boolean: pulumi.decodeInput(map['boolean'], pulumi.decodeBool),
      float: pulumi.decodeInput(map['float'], pulumi.decodeNumber),
      innerData: pulumi.decodeObjectInput(map['innerData'], InnerData.fromMap),
      innerDataList: pulumi.decodeOptionalInput(
        map['innerDataList'],
        (value) => pulumi.decodeObjectList(value, InnerData.fromMap),
      ),
      integer: pulumi.decodeInput(map['integer'], pulumi.decodeInt),
      optionalInner: pulumi.decodeOptionalObjectInput(
        map['optionalInner'],
        InnerData.fromMap,
      ),
      string_: pulumi.decodeInput(map['string'], pulumi.decodeString),
      stringMap: pulumi.decodeInput(
        map['stringMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
