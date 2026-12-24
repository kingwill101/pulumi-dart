// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_status_details.dart';
import 'summary_status_enum_value.dart';

/// Definition of InstanceStatusSummary
class const InstanceStatusSummary({
  /// &lt;p&gt;The system instance health or application instance health.&lt;/p&gt;
  final pulumi.Input<List<InstanceStatusDetails>?>? details,

  /// &lt;p&gt;The status.&lt;/p&gt;
  final pulumi.Input<SummaryStatusEnumValue?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceStatusDetails>,
            List<Map<String, dynamic>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceStatusDetails,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            SummaryStatusEnumValue,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeOptionalInput(
        map['details'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceStatusDetails.fromMap),
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        SummaryStatusEnumValue.fromMap,
      ),
    );
  }
}
