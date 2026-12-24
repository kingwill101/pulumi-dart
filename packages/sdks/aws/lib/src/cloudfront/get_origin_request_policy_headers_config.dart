// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_origin_request_policy_headers_config_header.dart';

class const GetOriginRequestPolicyHeadersConfig({
  required final pulumi.Input<String> headerBehavior,
  required final pulumi.Input<List<GetOriginRequestPolicyHeadersConfigHeader>>
  headers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerBehavior': headerBehavior,
      'headers':
          pulumi.Input.mapInputValue<
            List<GetOriginRequestPolicyHeadersConfigHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  GetOriginRequestPolicyHeadersConfigHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerBehavior: pulumi.decodeInput(
        map['headerBehavior'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOriginRequestPolicyHeadersConfigHeader.fromMap,
        ),
      ),
    );
  }
}
