// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_restart_rule_on_exit_codes.dart';

/// ContainerRestartRule describes how a container exit is handled.
class const ContainerRestartRule({
  /// Specifies the action taken on a container exit if the requirements are satisfied. The only possible value is "Restart" to restart the container.
  required final pulumi.Input<String> action,

  /// Represents the exit codes to check on container exits.
  final pulumi.Input<ContainerRestartRuleOnExitCodes?>? exitCodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'exitCodes':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerRestartRuleOnExitCodes,
            Map<String, dynamic>
          >(exitCodes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      exitCodes: pulumi.decodeOptionalObjectInput(
        map['exitCodes'],
        ContainerRestartRuleOnExitCodes.fromMap,
      ),
    );
  }
}
