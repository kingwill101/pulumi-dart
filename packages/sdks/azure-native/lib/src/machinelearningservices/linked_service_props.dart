// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_service_link_type.dart';

/// LinkedService specific properties.
class const LinkedServiceProps({
  /// The creation time of the linked service.
  final pulumi.Input<String?>? createdTime,

  /// Type of the link target.
  final pulumi.Input<LinkedServiceLinkType?>? linkType,

  /// ResourceId of the link target of the linked service.
  required final pulumi.Input<String> linkedServiceResourceId,

  /// The last modified time of the linked service.
  final pulumi.Input<String?>? modifiedTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdTime': ?createdTime,
      'linkType':
          ?pulumi.Input.mapOptionalInputValue<LinkedServiceLinkType, String>(
            linkType,
            (value) => value.wireValue,
          ),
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
      linkType: pulumi.decodeEnumOptionalInput(
        map['linkType'],
        LinkedServiceLinkType.fromValue,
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
