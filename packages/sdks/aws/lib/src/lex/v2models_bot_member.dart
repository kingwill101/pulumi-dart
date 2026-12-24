// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsBotMember({
  /// (Required) - Alias ID of a bot that is a member of this network of bots.
  required final pulumi.Input<String> aliasId,

  /// (Required) - Alias name of a bot that is a member of this network of bots.
  required final pulumi.Input<String> aliasName,

  /// (Required) - Unique ID of a bot that is a member of this network of bots.
  required final pulumi.Input<String> id,

  /// Name of the bot. The bot name must be unique in the account that creates the bot. Type String. Length Constraints: Minimum length of 1. Maximum length of 100.
  required final pulumi.Input<String> name,

  /// (Required) - Version of a bot that is a member of this network of bots.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasId': aliasId,
      'aliasName': aliasName,
      'id': id,
      'name': name,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasId: pulumi.decodeInput(map['aliasId'], pulumi.decodeString),
      aliasName: pulumi.decodeInput(map['aliasName'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
