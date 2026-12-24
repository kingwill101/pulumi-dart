// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationGatewayRedirectConfiguration({
  /// The ID of the Rewrite Rule Set
  required final pulumi.Input<String> id,

  /// Whether the path is included in the redirected URL.
  required final pulumi.Input<bool> includePath,

  /// Whether to include the query string in the redirected URL.
  required final pulumi.Input<bool> includeQueryString,

  /// The name of this Application Gateway.
  required final pulumi.Input<String> name,

  /// The type of redirect.
  required final pulumi.Input<String> redirectType,
  required final pulumi.Input<String> targetListenerId,

  /// The name of the listener to redirect to.
  required final pulumi.Input<String> targetListenerName,

  /// The URL to redirect the request to.
  required final pulumi.Input<String> targetUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'includePath': includePath,
      'includeQueryString': includeQueryString,
      'name': name,
      'redirectType': redirectType,
      'targetListenerId': targetListenerId,
      'targetListenerName': targetListenerName,
      'targetUrl': targetUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      includePath: pulumi.decodeInput(map['includePath'], pulumi.decodeBool),
      includeQueryString: pulumi.decodeInput(
        map['includeQueryString'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      redirectType: pulumi.decodeInput(
        map['redirectType'],
        pulumi.decodeString,
      ),
      targetListenerId: pulumi.decodeInput(
        map['targetListenerId'],
        pulumi.decodeString,
      ),
      targetListenerName: pulumi.decodeInput(
        map['targetListenerName'],
        pulumi.decodeString,
      ),
      targetUrl: pulumi.decodeInput(map['targetUrl'], pulumi.decodeString),
    );
  }
}
