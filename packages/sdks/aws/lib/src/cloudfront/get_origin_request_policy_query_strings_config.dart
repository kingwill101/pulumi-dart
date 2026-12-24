// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_origin_request_policy_query_strings_config_query_string.dart';

class const GetOriginRequestPolicyQueryStringsConfig({
  required final pulumi.Input<String> queryStringBehavior,
  required final pulumi.Input<
    List<GetOriginRequestPolicyQueryStringsConfigQueryString>
  >
  queryStrings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queryStringBehavior': queryStringBehavior,
      'queryStrings':
          pulumi.Input.mapInputValue<
            List<GetOriginRequestPolicyQueryStringsConfigQueryString>,
            List<Map<String, dynamic>>
          >(
            queryStrings,
            (value) =>
                pulumi.Input.encodeList<
                  GetOriginRequestPolicyQueryStringsConfigQueryString,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queryStringBehavior: pulumi.decodeInput(
        map['queryStringBehavior'],
        pulumi.decodeString,
      ),
      queryStrings: pulumi.decodeInput(
        map['queryStrings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOriginRequestPolicyQueryStringsConfigQueryString.fromMap,
        ),
      ),
    );
  }
}
