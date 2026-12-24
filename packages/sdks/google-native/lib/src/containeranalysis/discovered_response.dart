// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analysis_completed_response_containeranalysis_v1alpha1.dart';
import 'operation_response.dart';
import 'sbomstatus_response_containeranalysis_v1alpha1.dart';
import 'status_response_containeranalysis_v1alpha1.dart';

/// Provides information about the scan status of a discovered resource.
class const DiscoveredResponse({
  /// The list of analysis that were completed for a resource.
  required final pulumi.Input<
    AnalysisCompletedResponseContaineranalysisV1alpha1
  >
  analysisCompleted,

  /// Indicates any errors encountered during analysis of a resource. There could be 0 or more of these errors.
  required final pulumi.Input<List<StatusResponseContaineranalysisV1alpha1>>
  analysisError,

  /// The status of discovery for the resource.
  required final pulumi.Input<String> analysisStatus,

  /// When an error is encountered this will contain a LocalizedMessage under details to show to the user. The LocalizedMessage output only and populated by the API.
  required final pulumi.Input<StatusResponseContaineranalysisV1alpha1>
  analysisStatusError,

  /// The time occurrences related to this discovery occurrence were archived.
  required final pulumi.Input<String> archiveTime,

  /// Whether the resource is continuously analyzed.
  required final pulumi.Input<String> continuousAnalysis,

  /// The CPE of the resource being scanned.
  required final pulumi.Input<String> cpe,

  /// The last time this resource was scanned.
  required final pulumi.Input<String> lastScanTime,

  /// An operation that indicates the status of the current scan. This field is deprecated, do not use.
  required final pulumi.Input<OperationResponse> operation,

  /// The status of an SBOM generation.
  required final pulumi.Input<SBOMStatusResponseContaineranalysisV1alpha1>
  sbomStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysisCompleted':
          pulumi.Input.mapInputValue<
            AnalysisCompletedResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(analysisCompleted, (value) => value.toMap()),
      'analysisError':
          pulumi.Input.mapInputValue<
            List<StatusResponseContaineranalysisV1alpha1>,
            List<Map<String, dynamic>>
          >(
            analysisError,
            (value) =>
                pulumi.Input.encodeList<
                  StatusResponseContaineranalysisV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'analysisStatus': analysisStatus,
      'analysisStatusError':
          pulumi.Input.mapInputValue<
            StatusResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(analysisStatusError, (value) => value.toMap()),
      'archiveTime': archiveTime,
      'continuousAnalysis': continuousAnalysis,
      'cpe': cpe,
      'lastScanTime': lastScanTime,
      'operation':
          pulumi.Input.mapInputValue<OperationResponse, Map<String, dynamic>>(
            operation,
            (value) => value.toMap(),
          ),
      'sbomStatus':
          pulumi.Input.mapInputValue<
            SBOMStatusResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(sbomStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysisCompleted: pulumi.decodeObjectInput(
        map['analysisCompleted'],
        AnalysisCompletedResponseContaineranalysisV1alpha1.fromMap,
      ),
      analysisError: pulumi.decodeInput(
        map['analysisError'],
        (value) => pulumi.decodeObjectList(
          value,
          StatusResponseContaineranalysisV1alpha1.fromMap,
        ),
      ),
      analysisStatus: pulumi.decodeInput(
        map['analysisStatus'],
        pulumi.decodeString,
      ),
      analysisStatusError: pulumi.decodeObjectInput(
        map['analysisStatusError'],
        StatusResponseContaineranalysisV1alpha1.fromMap,
      ),
      archiveTime: pulumi.decodeInput(map['archiveTime'], pulumi.decodeString),
      continuousAnalysis: pulumi.decodeInput(
        map['continuousAnalysis'],
        pulumi.decodeString,
      ),
      cpe: pulumi.decodeInput(map['cpe'], pulumi.decodeString),
      lastScanTime: pulumi.decodeInput(
        map['lastScanTime'],
        pulumi.decodeString,
      ),
      operation: pulumi.decodeObjectInput(
        map['operation'],
        OperationResponse.fromMap,
      ),
      sbomStatus: pulumi.decodeObjectInput(
        map['sbomStatus'],
        SBOMStatusResponseContaineranalysisV1alpha1.fromMap,
      ),
    );
  }
}
