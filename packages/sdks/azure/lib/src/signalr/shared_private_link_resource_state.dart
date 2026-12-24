// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SharedPrivateLinkResource resources.
class const SharedPrivateLinkResourceState({
  /// The name of the Signalr Shared Private Link Resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The request message for requesting approval of the Shared Private Link Enabled Remote Resource.
  final pulumi.Input<String?>? requestMessage,

  /// The id of the Signalr Service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? signalrServiceId,

  /// The status of a private endpoint connection. Possible values are `Pending`, `Approved`, `Rejected` or `Disconnected`.
  final pulumi.Input<String?>? status,

  /// The sub resource name which the Signalr Private Endpoint can connect to. Possible values are `sites`, `vault`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? subResourceName,

  /// The ID of the Shared Private Link Enabled Remote Resource which this Signalr Private Endpoint should be connected to. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The `subResourceName` should match with the type of the `targetResourceId` that's being specified.
  final pulumi.Input<String?>? targetResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'requestMessage': ?requestMessage,
      'signalrServiceId': ?signalrServiceId,
      'status': ?status,
      'subResourceName': ?subResourceName,
      'targetResourceId': ?targetResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      requestMessage: pulumi.decodeOptionalInput(
        map['requestMessage'],
        pulumi.decodeString,
      ),
      signalrServiceId: pulumi.decodeOptionalInput(
        map['signalrServiceId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      subResourceName: pulumi.decodeOptionalInput(
        map['subResourceName'],
        pulumi.decodeString,
      ),
      targetResourceId: pulumi.decodeOptionalInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
