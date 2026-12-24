// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EntryLinkAspectAspect({
  /// (Output)
  /// The resource name of the type used to create this Aspect.
  final pulumi.Input<String?>? aspectType,

  /// (Output)
  /// The time when the Aspect was created.
  final pulumi.Input<String?>? createTime,

  /// The content of the aspect in JSON form, according to its aspect type schema. The maximum size of the field is 120KB (encoded as UTF-8).
  required final pulumi.Input<String> data,

  /// (Output)
  /// The path in the entry link under which the aspect is attached.
  final pulumi.Input<String?>? path,

  /// (Output)
  /// The time when the Aspect was last modified.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aspectType': ?aspectType,
      'createTime': ?createTime,
      'data': data,
      'path': ?path,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aspectType: pulumi.decodeOptionalInput(
        map['aspectType'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeInput(map['data'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
