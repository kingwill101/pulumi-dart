// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsBotDataPrivacy({
  /// (Required) -  For each Amazon Lex bot created with the Amazon Lex Model Building Service, you must specify whether your use of Amazon Lex is related to a website, program, or other application that is directed or targeted, in whole or in part, to children under age 13 and subject to the Children's Online Privacy Protection Act (COPPA) by specifying true or false in the childDirected field.
  required final pulumi.Input<bool> childDirected,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'childDirected': childDirected};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      childDirected: pulumi.decodeInput(
        map['childDirected'],
        pulumi.decodeBool,
      ),
    );
  }
}
