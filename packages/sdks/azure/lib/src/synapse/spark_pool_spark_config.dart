// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SparkPoolSparkConfig({
  /// The contents of a spark configuration.
  required final pulumi.Input<String> content,

  /// The name of the file where the spark configuration `content` will be stored.
  required final pulumi.Input<String> filename,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'content': content, 'filename': filename};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      filename: pulumi.decodeInput(map['filename'], pulumi.decodeString),
    );
  }
}
