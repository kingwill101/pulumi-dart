// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'batch_report_mode_type_enum_value_response.dart';
import 'batch_restrictions_response.dart';

/// Definition of ProjectBuildBatchConfig
class const ProjectBuildBatchConfigResponse({
  /// &lt;p&gt;Specifies how build status reports are sent to the source provider for the batch build. This property is only used when the source provider for your project is Bitbucket, GitHub, or GitHub Enterprise, and your project is configured to report build statuses to the source provider.&lt;/p&gt; &lt;dl&gt; &lt;dt&gt;REPORT_AGGREGATED_BATCH&lt;/dt&gt; &lt;dd&gt; &lt;p&gt;(Default) Aggregate all of the build statuses into a single status report.&lt;/p&gt; &lt;/dd&gt; &lt;dt&gt;REPORT_INDIVIDUAL_BUILDS&lt;/dt&gt; &lt;dd&gt; &lt;p&gt;Send a separate status report for each individual build.&lt;/p&gt; &lt;/dd&gt; &lt;/dl&gt;
  final pulumi.Input<BatchReportModeTypeEnumValueResponse?>? batchReportMode,

  /// &lt;p&gt;Specifies if the build artifacts for the batch build should be combined into a single artifact location.&lt;/p&gt;
  final pulumi.Input<bool?>? combineArtifacts,

  /// &lt;p&gt;A &lt;code&gt;BatchRestrictions&lt;/code&gt; object that specifies the restrictions for the batch build.&lt;/p&gt;
  final pulumi.Input<BatchRestrictionsResponse?>? restrictions,

  /// &lt;p&gt;Specifies the service role ARN for the batch build project.&lt;/p&gt;
  final pulumi.Input<String?>? serviceRole,

  /// &lt;p&gt;Specifies the maximum amount of time, in minutes, that the batch build must be completed in.&lt;/p&gt;
  final pulumi.Input<int?>? timeoutInMins,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchReportMode':
          ?pulumi.Input.mapOptionalInputValue<
            BatchReportModeTypeEnumValueResponse,
            Map<String, dynamic>
          >(batchReportMode, (value) => value.toMap()),
      'combineArtifacts': ?combineArtifacts,
      'restrictions':
          ?pulumi.Input.mapOptionalInputValue<
            BatchRestrictionsResponse,
            Map<String, dynamic>
          >(restrictions, (value) => value.toMap()),
      'serviceRole': ?serviceRole,
      'timeoutInMins': ?timeoutInMins,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchReportMode: pulumi.decodeOptionalObjectInput(
        map['batchReportMode'],
        BatchReportModeTypeEnumValueResponse.fromMap,
      ),
      combineArtifacts: pulumi.decodeOptionalInput(
        map['combineArtifacts'],
        pulumi.decodeBool,
      ),
      restrictions: pulumi.decodeOptionalObjectInput(
        map['restrictions'],
        BatchRestrictionsResponse.fromMap,
      ),
      serviceRole: pulumi.decodeOptionalInput(
        map['serviceRole'],
        pulumi.decodeString,
      ),
      timeoutInMins: pulumi.decodeOptionalInput(
        map['timeoutInMins'],
        pulumi.decodeInt,
      ),
    );
  }
}
