// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_sensitivity_score.dart';

/// Type of information detected by the API.
class const GooglePrivacyDlpV2InfoType({
  /// Name of the information type. Either a name of your choosing when creating a CustomInfoType, or one of the names listed at https://cloud.google.com/dlp/docs/infotypes-reference when specifying a built-in type. When sending Cloud DLP results to Data Catalog, infoType names should conform to the pattern `[A-Za-z0-9$_-]{1,64}`.
  final pulumi.Input<String?>? name,

  /// Optional custom sensitivity for this InfoType. This only applies to data profiling.
  final pulumi.Input<GooglePrivacyDlpV2SensitivityScore?>? sensitivityScore,

  /// Optional version name for this InfoType.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'sensitivityScore':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2SensitivityScore,
            Map<String, dynamic>
          >(sensitivityScore, (value) => value.toMap()),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sensitivityScore: pulumi.decodeOptionalObjectInput(
        map['sensitivityScore'],
        GooglePrivacyDlpV2SensitivityScore.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
