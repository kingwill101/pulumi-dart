// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apiservice_condition_patch.dart';

/// APIServiceStatus contains derived information about an API server
class const APIServiceStatusPatch({
  /// Current service state of apiService.
  final pulumi.Input<List<APIServiceConditionPatch>?>? conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<APIServiceConditionPatch>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  APIServiceConditionPatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, APIServiceConditionPatch.fromMap),
      ),
    );
  }
}
