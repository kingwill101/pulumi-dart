// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the properties of an existing shared private link resource managed by the Azure AI Search service.
class const SharedPrivateLinkResourcePropertiesResponse({
  /// The group ID from the provider of resource the shared private link resource is for.
  final pulumi.Input<String?>? groupId,

  /// The resource ID of the resource the shared private link resource is for.
  final pulumi.Input<String?>? privateLinkResourceId,

  /// The provisioning state of the shared private link resource. Valid values are Updating, Deleting, Failed, Succeeded or Incomplete.
  final pulumi.Input<String?>? provisioningState,

  /// The message for requesting approval of the shared private link resource.
  final pulumi.Input<String?>? requestMessage,

  /// Optional. Can be used to specify the Azure Resource Manager location of the resource for which a shared private link is being created. This is only required for those resources whose DNS configuration are regional (such as Azure Kubernetes Service).
  final pulumi.Input<String?>? resourceRegion,

  /// Status of the shared private link resource. Valid values are Pending, Approved, Rejected or Disconnected.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupId': ?groupId,
      'privateLinkResourceId': ?privateLinkResourceId,
      'provisioningState': ?provisioningState,
      'requestMessage': ?requestMessage,
      'resourceRegion': ?resourceRegion,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      privateLinkResourceId: pulumi.decodeOptionalInput(
        map['privateLinkResourceId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      requestMessage: pulumi.decodeOptionalInput(
        map['requestMessage'],
        pulumi.decodeString,
      ),
      resourceRegion: pulumi.decodeOptionalInput(
        map['resourceRegion'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
