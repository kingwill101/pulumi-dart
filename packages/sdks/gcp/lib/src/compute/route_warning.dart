// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_warning_data.dart';

class const RouteWarning({
  /// (Output)
  /// A warning code, if applicable. For example, Compute Engine returns
  /// NO_RESULTS_ON_PAGE if there are no results in the response.
  final pulumi.Input<String?>? code,

  /// (Output)
  /// Metadata about this warning in key: value format. For example:
  /// "data":   {  "key": "scope",  "value": "zones/us-east1-d"  }
  /// Structure is [documented below.
  final pulumi.Input<List<RouteWarningData>?>? datas,

  /// (Output)
  /// A human-readable description of the warning code.
  final pulumi.Input<String?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?code,
      'datas':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouteWarningData>,
            List<Map<String, dynamic>>
          >(
            datas,
            (value) =>
                pulumi.Input.encodeList<RouteWarningData, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'message': ?message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      datas: pulumi.decodeOptionalInput(
        map['datas'],
        (value) => pulumi.decodeObjectList(value, RouteWarningData.fromMap),
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
    );
  }
}
