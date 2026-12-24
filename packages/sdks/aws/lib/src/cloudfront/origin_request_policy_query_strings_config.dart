// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'origin_request_policy_query_strings_config_query_strings.dart';

class const OriginRequestPolicyQueryStringsConfig({
  required final pulumi.Input<String> queryStringBehavior,
  final pulumi.Input<OriginRequestPolicyQueryStringsConfigQueryStrings?>?
  queryStrings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queryStringBehavior': queryStringBehavior,
      'queryStrings':
          ?pulumi.Input.mapOptionalInputValue<
            OriginRequestPolicyQueryStringsConfigQueryStrings,
            Map<String, dynamic>
          >(queryStrings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queryStringBehavior: pulumi.decodeInput(
        map['queryStringBehavior'],
        pulumi.decodeString,
      ),
      queryStrings: pulumi.decodeOptionalObjectInput(
        map['queryStrings'],
        OriginRequestPolicyQueryStringsConfigQueryStrings.fromMap,
      ),
    );
  }
}
