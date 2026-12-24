// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_webpubsub_shared_private_link_resource_shared_private_link_resource_args_doc}
/// The set of arguments for SharedPrivateLinkResource.
/// {@endtemplate}
/// {@macro pulumi_webpubsub_shared_private_link_resource_shared_private_link_resource_args_doc}
class const SharedPrivateLinkResourceArgs({
  /// Specify the name of the Web Pubsub Shared Private Link Resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specify the request message for requesting approval of the Shared Private Link Enabled Remote Resource.
  final pulumi.Input<String?>? requestMessage,

  /// Specify the sub resource name which the Web Pubsub Private Endpoint is able to connect to. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The available sub resource can be retrieved by using `azure.webpubsub.getPrivateLinkResource` data source.
  required final pulumi.Input<String> subresourceName,

  /// Specify the ID of the Shared Private Link Enabled Remote Resource which this Web Pubsub Private Endpoint should be connected to. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The sub resource name should match with the type of the target resource id that's being specified.
  required final pulumi.Input<String> targetResourceId,

  /// Specify the id of the Web Pubsub. Changing this forces a new resource to be created.
  required final pulumi.Input<String> webPubsubId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'requestMessage': ?requestMessage,
      'subresourceName': subresourceName,
      'targetResourceId': targetResourceId,
      'webPubsubId': webPubsubId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      requestMessage: pulumi.decodeOptionalInput(
        map['requestMessage'],
        pulumi.decodeString,
      ),
      subresourceName: pulumi.decodeInput(
        map['subresourceName'],
        pulumi.decodeString,
      ),
      targetResourceId: pulumi.decodeInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
      webPubsubId: pulumi.decodeInput(map['webPubsubId'], pulumi.decodeString),
    );
  }
}
