// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_router_status_best_routes_for_router_warning_data.dart';

class const GetRouterStatusBestRoutesForRouterWarning({
  /// A warning code, if applicable. For example, Compute Engine returns
  /// NO_RESULTS_ON_PAGE if there are no results in the response.
  required final pulumi.Input<String> code,

  /// Metadata about this warning in key: value format. For example:
  /// "data": [  {  "key": "scope",  "value": "zones/us-east1-d"  }
  required final pulumi.Input<
    List<GetRouterStatusBestRoutesForRouterWarningData>
  >
  datas,

  /// A human-readable description of the warning code.
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'datas':
          pulumi.Input.mapInputValue<
            List<GetRouterStatusBestRoutesForRouterWarningData>,
            List<Map<String, dynamic>>
          >(
            datas,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouterStatusBestRoutesForRouterWarningData,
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
          GetRouterStatusBestRoutesForRouterWarningData.fromMap,
        ),
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
