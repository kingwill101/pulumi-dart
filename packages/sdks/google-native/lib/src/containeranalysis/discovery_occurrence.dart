// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analysis_completed.dart';
import 'discovery_occurrence_analysis_status.dart';
import 'discovery_occurrence_continuous_analysis.dart';
import 'sbomstatus.dart';
import 'status.dart';

/// Provides information about the analysis status of a discovered resource.
class const DiscoveryOccurrence({
  final pulumi.Input<AnalysisCompleted?>? analysisCompleted,

  /// Indicates any errors encountered during analysis of a resource. There could be 0 or more of these errors.
  final pulumi.Input<List<Status>?>? analysisError,

  /// The status of discovery for the resource.
  final pulumi.Input<DiscoveryOccurrenceAnalysisStatus?>? analysisStatus,

  /// When an error is encountered this will contain a LocalizedMessage under details to show to the user. The LocalizedMessage is output only and populated by the API.
  final pulumi.Input<Status?>? analysisStatusError,

  /// Whether the resource is continuously analyzed.
  final pulumi.Input<DiscoveryOccurrenceContinuousAnalysis?>?
  continuousAnalysis,

  /// The CPE of the resource being scanned.
  final pulumi.Input<String?>? cpe,

  /// The last time this resource was scanned.
  final pulumi.Input<String?>? lastScanTime,

  /// The status of an SBOM generation.
  final pulumi.Input<SBOMStatus?>? sbomStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysisCompleted':
          ?pulumi.Input.mapOptionalInputValue<
            AnalysisCompleted,
            Map<String, dynamic>
          >(analysisCompleted, (value) => value.toMap()),
      'analysisError':
          ?pulumi.Input.mapOptionalInputValue<
            List<Status>,
            List<Map<String, dynamic>>
          >(
            analysisError,
            (value) => pulumi.Input.encodeList<Status, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'analysisStatus':
          ?pulumi.Input.mapOptionalInputValue<
            DiscoveryOccurrenceAnalysisStatus,
            String
          >(analysisStatus, (value) => value.wireValue),
      'analysisStatusError':
          ?pulumi.Input.mapOptionalInputValue<Status, Map<String, dynamic>>(
            analysisStatusError,
            (value) => value.toMap(),
          ),
      'continuousAnalysis':
          ?pulumi.Input.mapOptionalInputValue<
            DiscoveryOccurrenceContinuousAnalysis,
            String
          >(continuousAnalysis, (value) => value.wireValue),
      'cpe': ?cpe,
      'lastScanTime': ?lastScanTime,
      'sbomStatus':
          ?pulumi.Input.mapOptionalInputValue<SBOMStatus, Map<String, dynamic>>(
            sbomStatus,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysisCompleted: pulumi.decodeOptionalObjectInput(
        map['analysisCompleted'],
        AnalysisCompleted.fromMap,
      ),
      analysisError: pulumi.decodeOptionalInput(
        map['analysisError'],
        (value) => pulumi.decodeObjectList(value, Status.fromMap),
      ),
      analysisStatus: pulumi.decodeEnumOptionalInput(
        map['analysisStatus'],
        DiscoveryOccurrenceAnalysisStatus.fromValue,
      ),
      analysisStatusError: pulumi.decodeOptionalObjectInput(
        map['analysisStatusError'],
        Status.fromMap,
      ),
      continuousAnalysis: pulumi.decodeEnumOptionalInput(
        map['continuousAnalysis'],
        DiscoveryOccurrenceContinuousAnalysis.fromValue,
      ),
      cpe: pulumi.decodeOptionalInput(map['cpe'], pulumi.decodeString),
      lastScanTime: pulumi.decodeOptionalInput(
        map['lastScanTime'],
        pulumi.decodeString,
      ),
      sbomStatus: pulumi.decodeOptionalObjectInput(
        map['sbomStatus'],
        SBOMStatus.fromMap,
      ),
    );
  }
}
