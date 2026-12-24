// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_token_condition_request_ip.dart';

class const AccountTokenCondition({
  /// Client IP restrictions.
  final pulumi.Input<AccountTokenConditionRequestIp?>? requestIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestIp':
          ?pulumi.Input.mapOptionalInputValue<
            AccountTokenConditionRequestIp,
            Map<String, dynamic>
          >(requestIp, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestIp: pulumi.decodeOptionalObjectInput(
        map['requestIp'],
        AccountTokenConditionRequestIp.fromMap,
      ),
    );
  }
}
