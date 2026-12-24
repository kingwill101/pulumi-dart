// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_create_content.dart';

class const VolumeCreate({
  /// Upload content from a URL or local file
  required final pulumi.Input<VolumeCreateContent> content,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content':
          pulumi.Input.mapInputValue<VolumeCreateContent, Map<String, dynamic>>(
            content,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeObjectInput(
        map['content'],
        VolumeCreateContent.fromMap,
      ),
    );
  }
}
