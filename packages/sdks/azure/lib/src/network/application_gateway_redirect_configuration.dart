// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationGatewayRedirectConfiguration({
  /// The ID of the Rewrite Rule Set
  final pulumi.Input<String?>? id,

  /// Whether to include the path in the redirected URL. Defaults to `false`
  final pulumi.Input<bool?>? includePath,

  /// Whether to include the query string in the redirected URL. Default to `false`
  final pulumi.Input<bool?>? includeQueryString,

  /// Unique name of the redirect configuration block
  required final pulumi.Input<String> name,

  /// The type of redirect. Possible values are `Permanent`, `Temporary`, `Found` and `SeeOther`
  required final pulumi.Input<String> redirectType,
  final pulumi.Input<String?>? targetListenerId,

  /// The name of the listener to redirect to. Cannot be set if `targetUrl` is set.
  final pulumi.Input<String?>? targetListenerName,

  /// The URL to redirect the request to. Cannot be set if `targetListenerName` is set.
  final pulumi.Input<String?>? targetUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'includePath': ?includePath,
      'includeQueryString': ?includeQueryString,
      'name': name,
      'redirectType': redirectType,
      'targetListenerId': ?targetListenerId,
      'targetListenerName': ?targetListenerName,
      'targetUrl': ?targetUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      includePath: pulumi.decodeOptionalInput(
        map['includePath'],
        pulumi.decodeBool,
      ),
      includeQueryString: pulumi.decodeOptionalInput(
        map['includeQueryString'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      redirectType: pulumi.decodeInput(
        map['redirectType'],
        pulumi.decodeString,
      ),
      targetListenerId: pulumi.decodeOptionalInput(
        map['targetListenerId'],
        pulumi.decodeString,
      ),
      targetListenerName: pulumi.decodeOptionalInput(
        map['targetListenerName'],
        pulumi.decodeString,
      ),
      targetUrl: pulumi.decodeOptionalInput(
        map['targetUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
