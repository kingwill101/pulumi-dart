// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_token_condition_request_ip.dart';

class const ApiTokenCondition({
  /// Client IP restrictions.
  final pulumi.Input<ApiTokenConditionRequestIp?>? requestIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestIp':
          ?pulumi.Input.mapOptionalInputValue<
            ApiTokenConditionRequestIp,
            Map<String, dynamic>
          >(requestIp, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestIp: pulumi.decodeOptionalObjectInput(
        map['requestIp'],
        ApiTokenConditionRequestIp.fromMap,
      ),
    );
  }
}
