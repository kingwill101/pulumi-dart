// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition for App Seen
class const AppSeenInfoResponse({
  /// category
  required final pulumi.Input<String> category,

  /// risk
  required final pulumi.Input<String> risk,

  /// standardPorts
  required final pulumi.Input<String> standardPorts,

  /// subCategory
  required final pulumi.Input<String> subCategory,

  /// tag
  required final pulumi.Input<String> tag,

  /// technology
  required final pulumi.Input<String> technology,

  /// title
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'risk': risk,
      'standardPorts': standardPorts,
      'subCategory': subCategory,
      'tag': tag,
      'technology': technology,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      risk: pulumi.decodeInput(map['risk'], pulumi.decodeString),
      standardPorts: pulumi.decodeInput(
        map['standardPorts'],
        pulumi.decodeString,
      ),
      subCategory: pulumi.decodeInput(map['subCategory'], pulumi.decodeString),
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
      technology: pulumi.decodeInput(map['technology'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
