// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'router_status_best_route_warning_data.dart';

class const RouterStatusBestRouteWarning({
  /// A warning code, if applicable. For example, Compute Engine returns
  /// NO_RESULTS_ON_PAGE if there are no results in the response.
  required final pulumi.Input<String> code,

  /// Metadata about this warning in key: value format. For example:
  /// "data": [  {  "key": "scope",  "value": "zones/us-east1-d"  }
  required final pulumi.Input<List<RouterStatusBestRouteWarningData>> datas,

  /// A human-readable description of the warning code.
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'datas':
          pulumi.Input.mapInputValue<
            List<RouterStatusBestRouteWarningData>,
            List<Map<String, dynamic>>
          >(
            datas,
            (value) =>
                pulumi.Input.encodeList<
                  RouterStatusBestRouteWarningData,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'message': message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      datas: pulumi.decodeInput(
        map['datas'],
        (value) => pulumi.decodeObjectList(
          value,
          RouterStatusBestRouteWarningData.fromMap,
        ),
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
