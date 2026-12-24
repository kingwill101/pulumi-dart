// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compliance_execution_summary_response.dart';
import 'compliance_severity_enum_value_response.dart';
import 'compliance_status_enum_value_response.dart';
import 'compliant_summary_response.dart';
import 'non_compliant_summary_response.dart';

/// Definition of awsSsmResourceComplianceSummaryItem
class const AwsSsmResourceComplianceSummaryItemPropertiesResponse({
  /// &lt;p&gt;The compliance type.&lt;/p&gt;
  final pulumi.Input<String?>? complianceType,

  /// &lt;p&gt;A list of items that are compliant for the resource.&lt;/p&gt;
  final pulumi.Input<CompliantSummaryResponse?>? compliantSummary,

  /// &lt;p&gt;Information about the execution.&lt;/p&gt;
  final pulumi.Input<ComplianceExecutionSummaryResponse?>? executionSummary,

  /// &lt;p&gt;A list of items that aren't compliant for the resource.&lt;/p&gt;
  final pulumi.Input<NonCompliantSummaryResponse?>? nonCompliantSummary,

  /// &lt;p&gt;The highest severity item found for the resource. The resource is compliant for this item.&lt;/p&gt;
  final pulumi.Input<ComplianceSeverityEnumValueResponse?>? overallSeverity,

  /// &lt;p&gt;The resource ID.&lt;/p&gt;
  final pulumi.Input<String?>? resourceId,

  /// &lt;p&gt;The resource type.&lt;/p&gt;
  final pulumi.Input<String?>? resourceType,

  /// &lt;p&gt;The compliance status for the resource.&lt;/p&gt;
  final pulumi.Input<ComplianceStatusEnumValueResponse?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'complianceType': ?complianceType,
      'compliantSummary':
          ?pulumi.Input.mapOptionalInputValue<
            CompliantSummaryResponse,
            Map<String, dynamic>
          >(compliantSummary, (value) => value.toMap()),
      'executionSummary':
          ?pulumi.Input.mapOptionalInputValue<
            ComplianceExecutionSummaryResponse,
            Map<String, dynamic>
          >(executionSummary, (value) => value.toMap()),
      'nonCompliantSummary':
          ?pulumi.Input.mapOptionalInputValue<
            NonCompliantSummaryResponse,
            Map<String, dynamic>
          >(nonCompliantSummary, (value) => value.toMap()),
      'overallSeverity':
          ?pulumi.Input.mapOptionalInputValue<
            ComplianceSeverityEnumValueResponse,
            Map<String, dynamic>
          >(overallSeverity, (value) => value.toMap()),
      'resourceId': ?resourceId,
      'resourceType': ?resourceType,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            ComplianceStatusEnumValueResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      complianceType: pulumi.decodeOptionalInput(
        map['complianceType'],
        pulumi.decodeString,
      ),
      compliantSummary: pulumi.decodeOptionalObjectInput(
        map['compliantSummary'],
        CompliantSummaryResponse.fromMap,
      ),
      executionSummary: pulumi.decodeOptionalObjectInput(
        map['executionSummary'],
        ComplianceExecutionSummaryResponse.fromMap,
      ),
      nonCompliantSummary: pulumi.decodeOptionalObjectInput(
        map['nonCompliantSummary'],
        NonCompliantSummaryResponse.fromMap,
      ),
      overallSeverity: pulumi.decodeOptionalObjectInput(
        map['overallSeverity'],
        ComplianceSeverityEnumValueResponse.fromMap,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        ComplianceStatusEnumValueResponse.fromMap,
      ),
    );
  }
}
