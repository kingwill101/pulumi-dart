// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceNetworkAclPublicNetwork({
  /// The allowed request types for the public network. Possible values are `ClientConnection`, `ServerConnection`, `RESTAPI` and `Trace`.
  ///
  /// &gt; **Note:** When `defaultAction` is `Allow`, `allowedRequestTypes`cannot be set.
  final pulumi.Input<List<String>?>? allowedRequestTypes,

  /// The denied request types for the public network. Possible values are `ClientConnection`, `ServerConnection`, `RESTAPI` and `Trace`.
  ///
  /// &gt; **Note:** When `defaultAction` is `Deny`, `deniedRequestTypes`cannot be set.
  ///
  /// &gt; **Note:** `allowedRequestTypes` - (Optional) and `deniedRequestTypes` cannot be set together.
  final pulumi.Input<List<String>?>? deniedRequestTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedRequestTypes': ?allowedRequestTypes,
      'deniedRequestTypes': ?deniedRequestTypes,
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
    );
  }
}
