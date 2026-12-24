// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustGatewayPolicyRuleSettingsBisoAdminControls({
  /// Configure copy behavior. If set to remote*only, users cannot copy isolated content from the remote browser to the local clipboard. If this field is absent, copying remains enabled. Applies only when version == "v2".
  /// Available values: "enabled", "disabled", "remote*only".
  final pulumi.Input<String?>? copy,

  /// Set to false to enable copy-pasting. Only applies when `version == "v1"`.
  final pulumi.Input<bool?>? dcp,

  /// Set to false to enable downloading. Only applies when `version == "v1"`.
  final pulumi.Input<bool?>? dd,

  /// Set to false to enable keyboard usage. Only applies when `version == "v1"`.
  final pulumi.Input<bool?>? dk,

  /// Configure download behavior. When set to remote*only, users can view downloads but cannot save them. If this field is absent, downloading remains enabled. Applies only when version == "v2".
  /// Available values: "enabled", "disabled", "remote*only".
  final pulumi.Input<String?>? download,

  /// Set to false to enable printing. Only applies when `version == "v1"`.
  final pulumi.Input<bool?>? dp,

  /// Set to false to enable uploading. Only applies when `version == "v1"`.
  final pulumi.Input<bool?>? du,

  /// Configure keyboard usage behavior. When set to enable*read*only*actions, only approved browser commands (find, copy, print, zoom, and select-all) may execute; other keyboard input is blocked from reaching the page. Copy and print remain subject to their independent controls. If this field is absent, keyboard usage remains enabled. Applies only when version == "v2". The enable*read*only*actions value requires an explicit version of "v2".
  /// Available values: "enabled", "disabled", "enable*read*only_actions".
  final pulumi.Input<String?>? keyboard,

  /// Configure paste behavior. If set to remote*only, users cannot paste content from the local clipboard into isolated pages. If this field is absent, pasting remains enabled. Applies only when version == "v2".
  /// Available values: "enabled", "disabled", "remote*only".
  final pulumi.Input<String?>? paste,

  /// Configure print behavior. Default, Printing is enabled. Applies only when version == "v2".
  /// Available values: "enabled", "disabled".
  final pulumi.Input<String?>? printing,

  /// Configure upload behavior. If this field is absent, uploading remains enabled. Applies only when version == "v2".
  /// Available values: "enabled", "disabled".
  final pulumi.Input<String?>? upload,

  /// Indicate which version of the browser isolation controls should apply.
  /// Available values: "v1", "v2".
  final pulumi.Input<String?>? version,

  /// Specify the watermark ID (UUID) to apply to the isolated browser session. When present, enables watermark rendering in the isolated browser.
  final pulumi.Input<String?>? wmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copy': ?copy,
      'dcp': ?dcp,
      'dd': ?dd,
      'dk': ?dk,
      'download': ?download,
      'dp': ?dp,
      'du': ?du,
      'keyboard': ?keyboard,
      'paste': ?paste,
      'printing': ?printing,
      'upload': ?upload,
      'version': ?version,
      'wmId': ?wmId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copy: pulumi.decodeOptionalInput(map['copy'], pulumi.decodeString),
      dcp: pulumi.decodeOptionalInput(map['dcp'], pulumi.decodeBool),
      dd: pulumi.decodeOptionalInput(map['dd'], pulumi.decodeBool),
      dk: pulumi.decodeOptionalInput(map['dk'], pulumi.decodeBool),
      download: pulumi.decodeOptionalInput(
        map['download'],
        pulumi.decodeString,
      ),
      dp: pulumi.decodeOptionalInput(map['dp'], pulumi.decodeBool),
      du: pulumi.decodeOptionalInput(map['du'], pulumi.decodeBool),
      keyboard: pulumi.decodeOptionalInput(
        map['keyboard'],
        pulumi.decodeString,
      ),
      paste: pulumi.decodeOptionalInput(map['paste'], pulumi.decodeString),
      printing: pulumi.decodeOptionalInput(
        map['printing'],
        pulumi.decodeString,
      ),
      upload: pulumi.decodeOptionalInput(map['upload'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      wmId: pulumi.decodeOptionalInput(map['wmId'], pulumi.decodeString),
    );
  }
}
