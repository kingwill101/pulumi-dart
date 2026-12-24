// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Image Quality Defects
class const GoogleCloudDocumentaiV1DocumentPageImageQualityScoresDetectedDefect({
  /// Confidence of detected defect. Range `[0, 1]` where `1` indicates strong confidence that the defect exists.
  final pulumi.Input<double?>? confidence,

  /// Name of the defect type. Supported values are: - `quality/defect_blurry` - `quality/defect_noisy` - `quality/defect_dark` - `quality/defect_faint` - `quality/defect_text_too_small` - `quality/defect_document_cutoff` - `quality/defect_text_cutoff` - `quality/defect_glare`
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'confidence': ?confidence, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidence: pulumi.decodeOptionalInput(
        map['confidence'],
        pulumi.decodeNumber,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
