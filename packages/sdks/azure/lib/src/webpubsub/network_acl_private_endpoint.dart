// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkAclPrivateEndpoint({
  /// The allowed request types for the Private Endpoint Connection. Possible values are `ClientConnection`, `ServerConnection`, `RESTAPI` and `Trace`.
  final pulumi.Input<List<String>?>? allowedRequestTypes,

  /// The denied request types for the Private Endpoint Connection. Possible values are `ClientConnection`, `ServerConnection`, `RESTAPI` and `Trace`.
  ///
  /// &gt; **Note:** When `defaultAction` is `Allow`, `allowedRequestTypes`cannot be set. When `defaultAction` is `Deny`, `deniedRequestTypes`cannot be set.
  final pulumi.Input<List<String>?>? deniedRequestTypes,

  /// The ID of the Private Endpoint which is based on the Web Pubsub service.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedRequestTypes': ?allowedRequestTypes,
      'deniedRequestTypes': ?deniedRequestTypes,
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedRequestTypes: pulumi.decodeOptionalInput(
        map['allowedRequestTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deniedRequestTypes: pulumi.decodeOptionalInput(
        map['deniedRequestTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
