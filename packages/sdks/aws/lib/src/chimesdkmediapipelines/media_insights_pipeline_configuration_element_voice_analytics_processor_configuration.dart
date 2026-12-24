// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MediaInsightsPipelineConfigurationElementVoiceAnalyticsProcessorConfiguration({
  /// Enable speaker search.
  required final pulumi.Input<String> speakerSearchStatus,

  /// Enable voice tone analysis.
  required final pulumi.Input<String> voiceToneAnalysisStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'speakerSearchStatus': speakerSearchStatus,
      'voiceToneAnalysisStatus': voiceToneAnalysisStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      speakerSearchStatus: pulumi.decodeInput(
        map['speakerSearchStatus'],
        pulumi.decodeString,
      ),
      voiceToneAnalysisStatus: pulumi.decodeInput(
        map['voiceToneAnalysisStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
