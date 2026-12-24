// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListNotebookKeysResultResponse({
  /// The primary access key of the Notebook
  required final pulumi.Input<String> primaryAccessKey,

  /// The secondary access key of the Notebook
  required final pulumi.Input<String> secondaryAccessKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primaryAccessKey': primaryAccessKey,
      'secondaryAccessKey': secondaryAccessKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryAccessKey: pulumi.decodeInput(
        map['primaryAccessKey'],
        pulumi.decodeString,
      ),
      secondaryAccessKey: pulumi.decodeInput(
        map['secondaryAccessKey'],
        pulumi.decodeString,
      ),
    );
  }
}
