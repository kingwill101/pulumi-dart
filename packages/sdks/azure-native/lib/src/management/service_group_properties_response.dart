// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parent_service_group_properties_response.dart';

/// ServiceGroup creation request body parameters.
class const ServiceGroupPropertiesResponse({
  /// The display name of the serviceGroup. For example, ServiceGroupTest1
  final pulumi.Input<String?>? displayName,

  /// The details of the parent serviceGroup.
  final pulumi.Input<ParentServiceGroupPropertiesResponse?>? parent,

  /// The provisioning state of the serviceGroup. For example, Running
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'parent':
          ?pulumi.Input.mapOptionalInputValue<
            ParentServiceGroupPropertiesResponse,
            Map<String, dynamic>
          >(parent, (value) => value.toMap()),
      'provisioningState': provisioningState,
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
        ParentServiceGroupPropertiesResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
