// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parent_service_group_properties.dart';

/// ServiceGroup creation request body parameters.
class const ServiceGroupProperties({
  /// The display name of the serviceGroup. For example, ServiceGroupTest1
  final pulumi.Input<String?>? displayName,

  /// The details of the parent serviceGroup.
  final pulumi.Input<ParentServiceGroupProperties?>? parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'parent':
          ?pulumi.Input.mapOptionalInputValue<
            ParentServiceGroupProperties,
            Map<String, dynamic>
          >(parent, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeOptionalObjectInput(
        map['parent'],
        ParentServiceGroupProperties.fromMap,
      ),
    );
  }
}
