// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pause_timeout_action.dart';

class const RollingPauseHook({
  /// Action ECS takes when this pause hook times out. ROLLBACK reverts the deployment, CONTINUE
  /// releases this hook while leaving any other unfinished hooks at the stage in effect.
  ///
  /// Default - AWS default of PauseTimeoutAction.ROLLBACK.
  final pulumi.Input<PauseTimeoutAction?>? timeoutAction,

  /// Number of minutes ECS waits for ContinueServiceDeployment before applying timeoutAction.
  ///
  /// Valid range: 1-20160 minutes (14 days).
  ///
  /// Default - AWS default of 1440 minutes (24 hours).
  final pulumi.Input<double?>? timeoutMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'timeoutAction':
          ?pulumi.Input.mapOptionalInputValue<PauseTimeoutAction, String>(
            timeoutAction,
            (value) => value.wireValue,
          ),
      'timeoutMinutes': ?timeoutMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      timeoutAction: pulumi.decodeEnumOptionalInput(
        map['timeoutAction'],
        PauseTimeoutAction.fromValue,
      ),
      timeoutMinutes: pulumi.decodeOptionalInput(
        map['timeoutMinutes'],
        pulumi.decodeNumber,
      ),
    );
  }
}
