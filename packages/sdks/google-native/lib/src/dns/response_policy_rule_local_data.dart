// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_record_set.dart';

class const ResponsePolicyRuleLocalData({
  /// All resource record sets for this selector, one per resource record type. The name must match the dns_name.
  final pulumi.Input<List<ResourceRecordSet>?>? localDatas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localDatas':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceRecordSet>,
            List<Map<String, dynamic>>
          >(
            localDatas,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceRecordSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localDatas: pulumi.decodeOptionalInput(
        map['localDatas'],
        (value) => pulumi.decodeObjectList(value, ResourceRecordSet.fromMap),
      ),
    );
  }
}
