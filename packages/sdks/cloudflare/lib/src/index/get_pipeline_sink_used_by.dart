// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPipelineSinkUsedBy({
  /// Indicates the API URL of the pipeline.
  required final pulumi.Input<String> href,

  /// Indicates the unique identifier of the pipeline.
  required final pulumi.Input<String> id,

  /// Indicates the type of resource using this sink.
  /// Available values: "pipeline".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'href': href, 'id': id, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      href: pulumi.decodeInput(map['href'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
