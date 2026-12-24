// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBotAssociationLexBot({
  /// Region that the Amazon Lex (V1) bot was created in.
  required final pulumi.Input<String> lexRegion,

  /// Name of the Amazon Lex (V1) bot.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lexRegion': lexRegion, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lexRegion: pulumi.decodeInput(map['lexRegion'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
