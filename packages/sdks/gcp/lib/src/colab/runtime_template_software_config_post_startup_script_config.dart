// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuntimeTemplateSoftwareConfigPostStartupScriptConfig({
  /// Post startup script to run after runtime is started.
  final pulumi.Input<String?>? postStartupScript,

  /// Post startup script behavior that defines download and execution behavior.
  /// Possible values are: `RUN_ONCE`, `RUN_EVERY_START`, `DOWNLOAD_AND_RUN_EVERY_START`.
  final pulumi.Input<String?>? postStartupScriptBehavior,

  /// Post startup script url to download. Example: https://bucket/script.sh.
  final pulumi.Input<String?>? postStartupScriptUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postStartupScript': ?postStartupScript,
      'postStartupScriptBehavior': ?postStartupScriptBehavior,
      'postStartupScriptUrl': ?postStartupScriptUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postStartupScript: pulumi.decodeOptionalInput(
        map['postStartupScript'],
        pulumi.decodeString,
      ),
      postStartupScriptBehavior: pulumi.decodeOptionalInput(
        map['postStartupScriptBehavior'],
        pulumi.decodeString,
      ),
      postStartupScriptUrl: pulumi.decodeOptionalInput(
        map['postStartupScriptUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
