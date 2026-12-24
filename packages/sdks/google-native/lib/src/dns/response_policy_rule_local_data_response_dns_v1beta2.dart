// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_record_set_response_dns_v1beta2.dart';

class const ResponsePolicyRuleLocalDataResponseDnsV1beta2({
  /// All resource record sets for this selector, one per resource record type. The name must match the dns_name.
  required final pulumi.Input<List<ResourceRecordSetResponseDnsV1beta2>>
  localDatas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localDatas':
          pulumi.Input.mapInputValue<
            List<ResourceRecordSetResponseDnsV1beta2>,
            List<Map<String, dynamic>>
          >(
            localDatas,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceRecordSetResponseDnsV1beta2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localDatas: pulumi.decodeInput(
        map['localDatas'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceRecordSetResponseDnsV1beta2.fromMap,
        ),
      ),
    );
  }
}
