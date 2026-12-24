// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_profile_wildfire_analysis_profile_wildfire_inline_ml_setting_file_exception.dart';
import 'security_profile_wildfire_analysis_profile_wildfire_inline_ml_setting_inline_ml_config.dart';

class const SecurityProfileWildfireAnalysisProfileWildfireInlineMlSetting({
  /// File exceptions to exclude from WildFire inline ML.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      SecurityProfileWildfireAnalysisProfileWildfireInlineMlSettingFileException
    >?
  >?
  fileExceptions,

  /// Defines what action to take for a specific file type in WildFire inline ML.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      SecurityProfileWildfireAnalysisProfileWildfireInlineMlSettingInlineMlConfig
    >?
  >?
  inlineMlConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileExceptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              SecurityProfileWildfireAnalysisProfileWildfireInlineMlSettingFileException
            >,
            List<Map<String, dynamic>>
          >(
            fileExceptions,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityProfileWildfireAnalysisProfileWildfireInlineMlSettingFileException,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inlineMlConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              SecurityProfileWildfireAnalysisProfileWildfireInlineMlSettingInlineMlConfig
            >,
            List<Map<String, dynamic>>
          >(
            inlineMlConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityProfileWildfireAnalysisProfileWildfireInlineMlSettingInlineMlConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileExceptions: pulumi.decodeOptionalInput(
        map['fileExceptions'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityProfileWildfireAnalysisProfileWildfireInlineMlSettingFileException
              .fromMap,
        ),
      ),
      inlineMlConfigs: pulumi.decodeOptionalInput(
        map['inlineMlConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityProfileWildfireAnalysisProfileWildfireInlineMlSettingInlineMlConfig
              .fromMap,
        ),
      ),
    );
  }
}
