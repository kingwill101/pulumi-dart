// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClassifierXmlClassifier({
  /// Identifier of the data format that the classifier matches.
  required final pulumi.Input<String> classification,

  /// XML tag designating the element that contains each record in an XML document being parsed. Note that this cannot identify a self-closing element (closed by `/&gt;`). An empty row element that contains only attributes can be parsed as long as it ends with a closing tag (for example, `&lt;row item_a="A" item_b="B"&gt;&lt;/row&gt;` is okay, but `&lt;row item_a="A" item_b="B" /&gt;` is not).
  required final pulumi.Input<String> rowTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classification': classification,
      'rowTag': rowTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classification: pulumi.decodeInput(
        map['classification'],
        pulumi.decodeString,
      ),
      rowTag: pulumi.decodeInput(map['rowTag'], pulumi.decodeString),
    );
  }
}
