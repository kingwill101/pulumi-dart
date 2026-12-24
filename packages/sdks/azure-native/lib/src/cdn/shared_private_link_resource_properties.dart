// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference.dart';
import 'shared_private_link_resource_status.dart';

/// Describes the properties of an existing Shared Private Link Resource to use when connecting to a private origin.
class const SharedPrivateLinkResourceProperties({
  /// The group id from the provider of resource the shared private link resource is for.
  final pulumi.Input<String?>? groupId,

  /// The resource id of the resource the shared private link resource is for.
  final pulumi.Input<ResourceReference?>? privateLink,

  /// The location of the shared private link resource
  final pulumi.Input<String?>? privateLinkLocation,

  /// The request message for requesting approval of the shared private link resource.
  final pulumi.Input<String?>? requestMessage,

  /// Status of the shared private link resource. Can be Pending, Approved, Rejected, Disconnected, or Timeout.
  final pulumi.Input<SharedPrivateLinkResourceStatus?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupId': ?groupId,
      'privateLink':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceReference,
            Map<String, dynamic>
          >(privateLink, (value) => value.toMap()),
      'privateLinkLocation': ?privateLinkLocation,
      'requestMessage': ?requestMessage,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            SharedPrivateLinkResourceStatus,
            String
          >(status, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      privateLink: pulumi.decodeOptionalObjectInput(
        map['privateLink'],
        ResourceReference.fromMap,
      ),
      privateLinkLocation: pulumi.decodeOptionalInput(
        map['privateLinkLocation'],
        pulumi.decodeString,
      ),
      requestMessage: pulumi.decodeOptionalInput(
        map['requestMessage'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeEnumOptionalInput(
        map['status'],
        SharedPrivateLinkResourceStatus.fromValue,
      ),
    );
  }
}
