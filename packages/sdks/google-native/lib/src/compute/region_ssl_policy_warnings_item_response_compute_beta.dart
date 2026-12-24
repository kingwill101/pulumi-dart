// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_ssl_policy_warnings_item_data_item_response_compute_beta.dart';

class const RegionSslPolicyWarningsItemResponseComputeBeta({
  /// A warning code, if applicable. For example, Compute Engine returns NO_RESULTS_ON_PAGE if there are no results in the response.
  required final pulumi.Input<String> code,

  /// Metadata about this warning in key: value format. For example: "data": [ { "key": "scope", "value": "zones/us-east1-d" }
  required final pulumi.Input<
    List<RegionSslPolicyWarningsItemDataItemResponseComputeBeta>
  >
  data,

  /// A human-readable description of the warning code.
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'data':
          pulumi.Input.mapInputValue<
            List<RegionSslPolicyWarningsItemDataItemResponseComputeBeta>,
            List<Map<String, dynamic>>
          >(
            data,
            (value) =>
                pulumi.Input.encodeList<
                  RegionSslPolicyWarningsItemDataItemResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'message': message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      data: pulumi.decodeInput(
        map['data'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionSslPolicyWarningsItemDataItemResponseComputeBeta.fromMap,
        ),
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
