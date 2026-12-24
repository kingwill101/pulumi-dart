// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_tokens_result_condition_request_ip.dart';

class const GetApiTokensResultCondition({
  /// Client IP restrictions.
  required final pulumi.Input<GetApiTokensResultConditionRequestIp> requestIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestIp':
          pulumi.Input.mapInputValue<
            GetApiTokensResultConditionRequestIp,
            Map<String, dynamic>
          >(requestIp, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestIp: pulumi.decodeObjectInput(
        map['requestIp'],
        GetApiTokensResultConditionRequestIp.fromMap,
      ),
    );
  }
}
