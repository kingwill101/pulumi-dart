// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analysis_completed_response.dart';
import 'sbomstatus_response.dart';
import 'status_response.dart';

/// Provides information about the analysis status of a discovered resource.
class const DiscoveryOccurrenceResponse({
  required final pulumi.Input<AnalysisCompletedResponse> analysisCompleted,

  /// Indicates any errors encountered during analysis of a resource. There could be 0 or more of these errors.
  required final pulumi.Input<List<StatusResponse>> analysisError,

  /// The status of discovery for the resource.
  required final pulumi.Input<String> analysisStatus,

  /// When an error is encountered this will contain a LocalizedMessage under details to show to the user. The LocalizedMessage is output only and populated by the API.
  required final pulumi.Input<StatusResponse> analysisStatusError,

  /// The time occurrences related to this discovery occurrence were archived.
  required final pulumi.Input<String> archiveTime,

  /// Whether the resource is continuously analyzed.
  required final pulumi.Input<String> continuousAnalysis,

  /// The CPE of the resource being scanned.
  required final pulumi.Input<String> cpe,

  /// The last time this resource was scanned.
  required final pulumi.Input<String> lastScanTime,

  /// The status of an SBOM generation.
  required final pulumi.Input<SBOMStatusResponse> sbomStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysisCompleted':
          pulumi.Input.mapInputValue<
            AnalysisCompletedResponse,
            Map<String, dynamic>
          >(analysisCompleted, (value) => value.toMap()),
      'analysisError':
          pulumi.Input.mapInputValue<
            List<StatusResponse>,
            List<Map<String, dynamic>>
          >(
            analysisError,
            (value) =>
                pulumi.Input.encodeList<StatusResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'analysisStatus': analysisStatus,
      'analysisStatusError':
          pulumi.Input.mapInputValue<StatusResponse, Map<String, dynamic>>(
            analysisStatusError,
            (value) => value.toMap(),
          ),
      'archiveTime': archiveTime,
      'continuousAnalysis': continuousAnalysis,
      'cpe': cpe,
      'lastScanTime': lastScanTime,
      'sbomStatus':
          pulumi.Input.mapInputValue<SBOMStatusResponse, Map<String, dynamic>>(
            sbomStatus,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysisCompleted: pulumi.decodeObjectInput(
        map['analysisCompleted'],
        AnalysisCompletedResponse.fromMap,
      ),
      analysisError: pulumi.decodeInput(
        map['analysisError'],
        (value) => pulumi.decodeObjectList(value, StatusResponse.fromMap),
      ),
      analysisStatus: pulumi.decodeInput(
        map['analysisStatus'],
        pulumi.decodeString,
      ),
      analysisStatusError: pulumi.decodeObjectInput(
        map['analysisStatusError'],
        StatusResponse.fromMap,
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
      sbomStatus: pulumi.decodeObjectInput(
        map['sbomStatus'],
        SBOMStatusResponse.fromMap,
      ),
    );
  }
}
