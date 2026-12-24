// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The command used in the test
class const CommandResponse({
  /// The action of the command.
  required final pulumi.Input<String> action,

  /// Specifies whether to run the command even if a previous command is failed.
  final pulumi.Input<bool?>? alwaysRun,

  /// Specifies whether to apply update before the command.
  final pulumi.Input<bool?>? applyUpdateBefore,

  /// The content of the command. The content depends on source type.
  required final pulumi.Input<String> content,

  /// The type of command content.
  required final pulumi.Input<String> contentType,

  /// Specifies whether to enroll Intune before the command.
  final pulumi.Input<bool?>? enrollIntuneBefore,

  /// Specifies whether to install first party applications before running the command.
  final pulumi.Input<bool?>? install1PAppBefore,

  /// Specifies the max run time of the command.
  final pulumi.Input<int?>? maxRunTime,

  /// The name of the command.
  required final pulumi.Input<String> name,

  /// Specifies whether the command is assigned to be executed after in-place upgrade.
  final pulumi.Input<bool?>? postUpgrade,

  /// Specifies whether the command is assigned to be executed before in-place upgrade.
  final pulumi.Input<bool?>? preUpgrade,

  /// Specifies whether to restart the VM after the command executed.
  final pulumi.Input<bool?>? restartAfter,

  /// Specifies whether to run the command in interactive mode.
  final pulumi.Input<bool?>? runAsInteractive,

  /// Specifies whether to run the command as administrator.
  final pulumi.Input<bool?>? runElevated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'alwaysRun': ?alwaysRun,
      'applyUpdateBefore': ?applyUpdateBefore,
      'content': content,
      'contentType': contentType,
      'enrollIntuneBefore': ?enrollIntuneBefore,
      'install1PAppBefore': ?install1PAppBefore,
      'maxRunTime': ?maxRunTime,
      'name': name,
      'postUpgrade': ?postUpgrade,
      'preUpgrade': ?preUpgrade,
      'restartAfter': ?restartAfter,
      'runAsInteractive': ?runAsInteractive,
      'runElevated': ?runElevated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      alwaysRun: pulumi.decodeOptionalInput(
        map['alwaysRun'],
        pulumi.decodeBool,
      ),
      applyUpdateBefore: pulumi.decodeOptionalInput(
        map['applyUpdateBefore'],
        pulumi.decodeBool,
      ),
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
      enrollIntuneBefore: pulumi.decodeOptionalInput(
        map['enrollIntuneBefore'],
        pulumi.decodeBool,
      ),
      install1PAppBefore: pulumi.decodeOptionalInput(
        map['install1PAppBefore'],
        pulumi.decodeBool,
      ),
      maxRunTime: pulumi.decodeOptionalInput(
        map['maxRunTime'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      postUpgrade: pulumi.decodeOptionalInput(
        map['postUpgrade'],
        pulumi.decodeBool,
      ),
      preUpgrade: pulumi.decodeOptionalInput(
        map['preUpgrade'],
        pulumi.decodeBool,
      ),
      restartAfter: pulumi.decodeOptionalInput(
        map['restartAfter'],
        pulumi.decodeBool,
      ),
      runAsInteractive: pulumi.decodeOptionalInput(
        map['runAsInteractive'],
        pulumi.decodeBool,
      ),
      runElevated: pulumi.decodeOptionalInput(
        map['runElevated'],
        pulumi.decodeBool,
      ),
    );
  }
}
