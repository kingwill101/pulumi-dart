// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SnippetMetadata({
  /// Specify the name of the file that contains the main module of the snippet.
  required final pulumi.Input<String> mainModule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mainModule': mainModule};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mainModule: pulumi.decodeInput(map['mainModule'], pulumi.decodeString),
    );
  }
}
