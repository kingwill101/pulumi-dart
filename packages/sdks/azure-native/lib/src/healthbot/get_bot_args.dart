// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_healthbot_get_bot_args_doc}
/// Arguments for getBot.
/// {@endtemplate}
/// {@macro pulumi_healthbot_get_bot_args_doc}
class const GetBotArgs({
  /// The name of the Bot resource.
  required final pulumi.Input<String> botName,

  /// The name of the Bot resource group in the user subscription.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botName': botName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botName: pulumi.decodeInput(map['botName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
