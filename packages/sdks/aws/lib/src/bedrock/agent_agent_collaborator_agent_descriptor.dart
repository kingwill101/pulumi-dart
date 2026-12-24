// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentAgentCollaboratorAgentDescriptor({
  /// ARN of the Alias of an Agent to use as the collaborator.
  required final pulumi.Input<String> aliasArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'aliasArn': aliasArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasArn: pulumi.decodeInput(map['aliasArn'], pulumi.decodeString),
    );
  }
}
