// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes stage and necessary actions to be taken by the user to complete the installation. Used for GitHub and GitHub Enterprise based connections.
class const InstallationStateResponse({
  /// Link to follow for next action. Empty string if the installation is already complete.
  required final pulumi.Input<String> actionUri,

  /// Message of what the user should do next to continue the installation. Empty string if the installation is already complete.
  required final pulumi.Input<String> message,

  /// Current step of the installation process.
  required final pulumi.Input<String> stage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionUri': actionUri,
      'message': message,
      'stage': stage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionUri: pulumi.decodeInput(map['actionUri'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      stage: pulumi.decodeInput(map['stage'], pulumi.decodeString),
    );
  }
}
