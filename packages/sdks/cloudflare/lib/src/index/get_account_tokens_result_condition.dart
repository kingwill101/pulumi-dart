// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_tokens_result_condition_request_ip.dart';

class const GetAccountTokensResultCondition({
  /// Client IP restrictions.
  required final pulumi.Input<GetAccountTokensResultConditionRequestIp>
  requestIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestIp':
          pulumi.Input.mapInputValue<
            GetAccountTokensResultConditionRequestIp,
            Map<String, dynamic>
          >(requestIp, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestIp: pulumi.decodeObjectInput(
        map['requestIp'],
        GetAccountTokensResultConditionRequestIp.fromMap,
      ),
    );
  }
}
