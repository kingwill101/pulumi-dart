// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SettingsApplicationSettingsAccessDeniedPageSettings({
  /// The URI to be redirected to when access is denied.
  final pulumi.Input<String?>? accessDeniedPageUri,

  /// Whether to generate a troubleshooting URL on access denied events to this application.
  final pulumi.Input<bool?>? generateTroubleshootingUri,

  /// Whether to generate remediation token on access denied events to this application.
  final pulumi.Input<bool?>? remediationTokenGenerationEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessDeniedPageUri': ?accessDeniedPageUri,
      'generateTroubleshootingUri': ?generateTroubleshootingUri,
      'remediationTokenGenerationEnabled': ?remediationTokenGenerationEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessDeniedPageUri: pulumi.decodeOptionalInput(
        map['accessDeniedPageUri'],
        pulumi.decodeString,
      ),
      generateTroubleshootingUri: pulumi.decodeOptionalInput(
        map['generateTroubleshootingUri'],
        pulumi.decodeBool,
      ),
      remediationTokenGenerationEnabled: pulumi.decodeOptionalInput(
        map['remediationTokenGenerationEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
