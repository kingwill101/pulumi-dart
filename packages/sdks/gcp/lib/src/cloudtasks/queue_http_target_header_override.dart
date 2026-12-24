// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'queue_http_target_header_override_header.dart';

class const QueueHttpTargetHeaderOverride({
  /// Header embodying a key and a value.
  /// Structure is documented below.
  required final pulumi.Input<QueueHttpTargetHeaderOverrideHeader> header,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'header':
          pulumi.Input.mapInputValue<
            QueueHttpTargetHeaderOverrideHeader,
            Map<String, dynamic>
          >(header, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      header: pulumi.decodeObjectInput(
        map['header'],
        QueueHttpTargetHeaderOverrideHeader.fromMap,
      ),
    );
  }
}
