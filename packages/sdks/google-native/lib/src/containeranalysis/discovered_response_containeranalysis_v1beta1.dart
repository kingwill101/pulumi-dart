// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analysis_completed_response_containeranalysis_v1beta1.dart';
import 'sbomstatus_response_containeranalysis_v1beta1.dart';
import 'status_response_containeranalysis_v1beta1.dart';

/// Provides information about the analysis status of a discovered resource.
class const DiscoveredResponseContaineranalysisV1beta1({
  required final pulumi.Input<AnalysisCompletedResponseContaineranalysisV1beta1>
  analysisCompleted,

  /// Indicates any errors encountered during analysis of a resource. There could be 0 or more of these errors.
  required final pulumi.Input<List<StatusResponseContaineranalysisV1beta1>>
  analysisError,

  /// The status of discovery for the resource.
  required final pulumi.Input<String> analysisStatus,

  /// When an error is encountered this will contain a LocalizedMessage under details to show to the user. The LocalizedMessage is output only and populated by the API.
  required final pulumi.Input<StatusResponseContaineranalysisV1beta1>
  analysisStatusError,

  /// Whether the resource is continuously analyzed.
  required final pulumi.Input<String> continuousAnalysis,

  /// The last time continuous analysis was done for this resource. Deprecated, do not use.
  required final pulumi.Input<String> lastAnalysisTime,

  /// The last time this resource was scanned.
  required final pulumi.Input<String> lastScanTime,

  /// The status of an SBOM generation.
  required final pulumi.Input<SBOMStatusResponseContaineranalysisV1beta1>
  sbomStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysisCompleted':
          pulumi.Input.mapInputValue<
            AnalysisCompletedResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(analysisCompleted, (value) => value.toMap()),
      'analysisError':
          pulumi.Input.mapInputValue<
            List<StatusResponseContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            analysisError,
            (value) =>
                pulumi.Input.encodeList<
                  StatusResponseContaineranalysisV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'analysisStatus': analysisStatus,
      'analysisStatusError':
          pulumi.Input.mapInputValue<
            StatusResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(analysisStatusError, (value) => value.toMap()),
      'continuousAnalysis': continuousAnalysis,
      'lastAnalysisTime': lastAnalysisTime,
      'lastScanTime': lastScanTime,
      'sbomStatus':
          pulumi.Input.mapInputValue<
            SBOMStatusResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(sbomStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysisCompleted: pulumi.decodeObjectInput(
        map['analysisCompleted'],
        AnalysisCompletedResponseContaineranalysisV1beta1.fromMap,
      ),
      analysisError: pulumi.decodeInput(
        map['analysisError'],
        (value) => pulumi.decodeObjectList(
          value,
          StatusResponseContaineranalysisV1beta1.fromMap,
        ),
      ),
      analysisStatus: pulumi.decodeInput(
        map['analysisStatus'],
        pulumi.decodeString,
      ),
      analysisStatusError: pulumi.decodeObjectInput(
        map['analysisStatusError'],
        StatusResponseContaineranalysisV1beta1.fromMap,
      ),
      continuousAnalysis: pulumi.decodeInput(
        map['continuousAnalysis'],
        pulumi.decodeString,
      ),
      lastAnalysisTime: pulumi.decodeInput(
        map['lastAnalysisTime'],
        pulumi.decodeString,
      ),
      lastScanTime: pulumi.decodeInput(
        map['lastScanTime'],
        pulumi.decodeString,
      ),
      sbomStatus: pulumi.decodeObjectInput(
        map['sbomStatus'],
        SBOMStatusResponseContaineranalysisV1beta1.fromMap,
      ),
    );
  }
}
