// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_webpubsub_web_pub_sub_shared_private_link_resource_args_doc}
/// The set of arguments for WebPubSubSharedPrivateLinkResource.
/// {@endtemplate}
/// {@macro pulumi_webpubsub_web_pub_sub_shared_private_link_resource_args_doc}
class const WebPubSubSharedPrivateLinkResourceArgs({
  /// The group id from the provider of resource the shared private link resource is for
  required final pulumi.Input<String> groupId,

  /// The resource id of the resource the shared private link resource is for
  required final pulumi.Input<String> privateLinkResourceId,

  /// The request message for requesting approval of the shared private link resource
  final pulumi.Input<String?>? requestMessage,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the resource.
  required final pulumi.Input<String> resourceName,

  /// The name of the shared private link resource.
  final pulumi.Input<String?>? sharedPrivateLinkResourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupId': groupId,
      'privateLinkResourceId': privateLinkResourceId,
      'requestMessage': ?requestMessage,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'sharedPrivateLinkResourceName': ?sharedPrivateLinkResourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      privateLinkResourceId: pulumi.decodeInput(
        map['privateLinkResourceId'],
        pulumi.decodeString,
      ),
      requestMessage: pulumi.decodeOptionalInput(
        map['requestMessage'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      sharedPrivateLinkResourceName: pulumi.decodeOptionalInput(
        map['sharedPrivateLinkResourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
