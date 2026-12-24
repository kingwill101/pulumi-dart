// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analysis_completed_containeranalysis_v1beta1.dart';
import 'discovered_analysis_status_containeranalysis_v1beta1.dart';
import 'discovered_continuous_analysis_containeranalysis_v1beta1.dart';
import 'sbomstatus_containeranalysis_v1beta1.dart';
import 'status_containeranalysis_v1beta1.dart';

/// Provides information about the analysis status of a discovered resource.
class const DiscoveredContaineranalysisV1beta1({
  final pulumi.Input<AnalysisCompletedContaineranalysisV1beta1?>?
  analysisCompleted,

  /// Indicates any errors encountered during analysis of a resource. There could be 0 or more of these errors.
  final pulumi.Input<List<StatusContaineranalysisV1beta1>?>? analysisError,

  /// The status of discovery for the resource.
  final pulumi.Input<DiscoveredAnalysisStatusContaineranalysisV1beta1?>?
  analysisStatus,

  /// When an error is encountered this will contain a LocalizedMessage under details to show to the user. The LocalizedMessage is output only and populated by the API.
  final pulumi.Input<StatusContaineranalysisV1beta1?>? analysisStatusError,

  /// Whether the resource is continuously analyzed.
  final pulumi.Input<DiscoveredContinuousAnalysisContaineranalysisV1beta1?>?
  continuousAnalysis,

  /// The last time continuous analysis was done for this resource. Deprecated, do not use.
  final pulumi.Input<String?>? lastAnalysisTime,

  /// The last time this resource was scanned.
  final pulumi.Input<String?>? lastScanTime,

  /// The status of an SBOM generation.
  final pulumi.Input<SBOMStatusContaineranalysisV1beta1?>? sbomStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysisCompleted':
          ?pulumi.Input.mapOptionalInputValue<
            AnalysisCompletedContaineranalysisV1beta1,
            Map<String, dynamic>
          >(analysisCompleted, (value) => value.toMap()),
      'analysisError':
          ?pulumi.Input.mapOptionalInputValue<
            List<StatusContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            analysisError,
            (value) =>
                pulumi.Input.encodeList<
                  StatusContaineranalysisV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'analysisStatus':
          ?pulumi.Input.mapOptionalInputValue<
            DiscoveredAnalysisStatusContaineranalysisV1beta1,
            String
          >(analysisStatus, (value) => value.wireValue),
      'analysisStatusError':
          ?pulumi.Input.mapOptionalInputValue<
            StatusContaineranalysisV1beta1,
            Map<String, dynamic>
          >(analysisStatusError, (value) => value.toMap()),
      'continuousAnalysis':
          ?pulumi.Input.mapOptionalInputValue<
            DiscoveredContinuousAnalysisContaineranalysisV1beta1,
            String
          >(continuousAnalysis, (value) => value.wireValue),
      'lastAnalysisTime': ?lastAnalysisTime,
      'lastScanTime': ?lastScanTime,
      'sbomStatus':
          ?pulumi.Input.mapOptionalInputValue<
            SBOMStatusContaineranalysisV1beta1,
            Map<String, dynamic>
          >(sbomStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysisCompleted: pulumi.decodeOptionalObjectInput(
        map['analysisCompleted'],
        AnalysisCompletedContaineranalysisV1beta1.fromMap,
      ),
      analysisError: pulumi.decodeOptionalInput(
        map['analysisError'],
        (value) => pulumi.decodeObjectList(
          value,
          StatusContaineranalysisV1beta1.fromMap,
        ),
      ),
      analysisStatus: pulumi.decodeEnumOptionalInput(
        map['analysisStatus'],
        DiscoveredAnalysisStatusContaineranalysisV1beta1.fromValue,
      ),
      analysisStatusError: pulumi.decodeOptionalObjectInput(
        map['analysisStatusError'],
        StatusContaineranalysisV1beta1.fromMap,
      ),
      continuousAnalysis: pulumi.decodeEnumOptionalInput(
        map['continuousAnalysis'],
        DiscoveredContinuousAnalysisContaineranalysisV1beta1.fromValue,
      ),
      lastAnalysisTime: pulumi.decodeOptionalInput(
        map['lastAnalysisTime'],
        pulumi.decodeString,
      ),
      lastScanTime: pulumi.decodeOptionalInput(
        map['lastScanTime'],
        pulumi.decodeString,
      ),
      sbomStatus: pulumi.decodeOptionalObjectInput(
        map['sbomStatus'],
        SBOMStatusContaineranalysisV1beta1.fromMap,
      ),
    );
  }
}
