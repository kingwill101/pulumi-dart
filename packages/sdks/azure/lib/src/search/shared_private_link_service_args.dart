// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_search_shared_private_link_service_shared_private_link_service_args_doc}
/// The set of arguments for SharedPrivateLinkService.
/// {@endtemplate}
/// {@macro pulumi_search_shared_private_link_service_shared_private_link_service_args_doc}
class const SharedPrivateLinkServiceArgs({
  /// Specify the name of the Azure Search Shared Private Link Resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specify the request message for requesting approval of the Shared Private Link Enabled Remote Resource.
  final pulumi.Input<String?>? requestMessage,

  /// Specify the id of the Azure Search Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> searchServiceId,

  /// Specify the sub resource name which the Azure Search Private Endpoint is able to connect to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> subresourceName,

  /// Specify the ID of the Shared Private Link Enabled Remote Resource which this Azure Search Private Endpoint should be connected to. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The sub resource name should match with the type of the target resource id that's being specified.
  required final pulumi.Input<String> targetResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'requestMessage': ?requestMessage,
      'searchServiceId': searchServiceId,
      'subresourceName': subresourceName,
      'targetResourceId': targetResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      requestMessage: pulumi.decodeOptionalInput(
        map['requestMessage'],
        pulumi.decodeString,
      ),
      searchServiceId: pulumi.decodeInput(
        map['searchServiceId'],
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
    );
  }
}
