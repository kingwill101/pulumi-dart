// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_record_set_response.dart';

class const ResponsePolicyRuleLocalDataResponse({
  /// All resource record sets for this selector, one per resource record type. The name must match the dns_name.
  required final pulumi.Input<List<ResourceRecordSetResponse>> localDatas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localDatas':
          pulumi.Input.mapInputValue<
            List<ResourceRecordSetResponse>,
            List<Map<String, dynamic>>
          >(
            localDatas,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceRecordSetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localDatas: pulumi.decodeInput(
        map['localDatas'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceRecordSetResponse.fromMap),
      ),
    );
  }
}
