// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_token_condition_request_ip.dart';

class const GetApiTokenCondition({
  /// Client IP restrictions.
  required final pulumi.Input<GetApiTokenConditionRequestIp> requestIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestIp':
          pulumi.Input.mapInputValue<
            GetApiTokenConditionRequestIp,
            Map<String, dynamic>
          >(requestIp, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestIp: pulumi.decodeObjectInput(
        map['requestIp'],
        GetApiTokenConditionRequestIp.fromMap,
      ),
    );
  }
}
