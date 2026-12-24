// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_token_condition_request_ip.dart';

class const GetAccountTokenCondition({
  /// Client IP restrictions.
  required final pulumi.Input<GetAccountTokenConditionRequestIp> requestIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestIp':
          pulumi.Input.mapInputValue<
            GetAccountTokenConditionRequestIp,
            Map<String, dynamic>
          >(requestIp, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestIp: pulumi.decodeObjectInput(
        map['requestIp'],
        GetAccountTokenConditionRequestIp.fromMap,
      ),
    );
  }
}
