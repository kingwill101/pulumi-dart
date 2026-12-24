// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_restart_rule_on_exit_codes_patch.dart';

/// ContainerRestartRule describes how a container exit is handled.
class const ContainerRestartRulePatch({
  /// Specifies the action taken on a container exit if the requirements are satisfied. The only possible value is "Restart" to restart the container.
  final pulumi.Input<String?>? action,

  /// Represents the exit codes to check on container exits.
  final pulumi.Input<ContainerRestartRuleOnExitCodesPatch?>? exitCodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'exitCodes':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerRestartRuleOnExitCodesPatch,
            Map<String, dynamic>
          >(exitCodes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      exitCodes: pulumi.decodeOptionalObjectInput(
        map['exitCodes'],
        ContainerRestartRuleOnExitCodesPatch.fromMap,
      ),
    );
  }
}
