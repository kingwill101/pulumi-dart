// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Article details of the insight like title, description etc
class const ContentResponse({
  /// Description of the insight
  required final pulumi.Input<String> description,

  /// Title of the insight
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': description, 'title': title};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
