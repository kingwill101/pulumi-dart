// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// LinkedService specific properties.
class const LinkedServicePropsResponse({
  /// The creation time of the linked service.
  final pulumi.Input<String?>? createdTime,

  /// Type of the link target.
  final pulumi.Input<String?>? linkType,

  /// ResourceId of the link target of the linked service.
  required final pulumi.Input<String> linkedServiceResourceId,

  /// The last modified time of the linked service.
  final pulumi.Input<String?>? modifiedTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdTime': ?createdTime,
      'linkType': ?linkType,
      'linkedServiceResourceId': linkedServiceResourceId,
      'modifiedTime': ?modifiedTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
        pulumi.decodeString,
      ),
      linkType: pulumi.decodeOptionalInput(
        map['linkType'],
        pulumi.decodeString,
      ),
      linkedServiceResourceId: pulumi.decodeInput(
        map['linkedServiceResourceId'],
        pulumi.decodeString,
      ),
      modifiedTime: pulumi.decodeOptionalInput(
        map['modifiedTime'],
        pulumi.decodeString,
      ),
    );
  }
}
