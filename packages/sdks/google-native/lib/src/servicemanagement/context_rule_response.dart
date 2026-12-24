// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A context rule provides information about the context for an individual API element.
class const ContextRuleResponse({
  /// A list of full type names or extension IDs of extensions allowed in grpc side channel from client to backend.
  required final pulumi.Input<List<String>> allowedRequestExtensions,

  /// A list of full type names or extension IDs of extensions allowed in grpc side channel from backend to client.
  required final pulumi.Input<List<String>> allowedResponseExtensions,

  /// A list of full type names of provided contexts.
  required final pulumi.Input<List<String>> provided,

  /// A list of full type names of requested contexts.
  required final pulumi.Input<List<String>> requested,

  /// Selects the methods to which this rule applies. Refer to selector for syntax details.
  required final pulumi.Input<String> selector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedRequestExtensions': allowedRequestExtensions,
      'allowedResponseExtensions': allowedResponseExtensions,
      'provided': provided,
      'requested': requested,
      'selector': selector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedRequestExtensions: pulumi.decodeInput(
        map['allowedRequestExtensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedResponseExtensions: pulumi.decodeInput(
        map['allowedResponseExtensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provided: pulumi.decodeInput(
        map['provided'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      requested: pulumi.decodeInput(
        map['requested'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      selector: pulumi.decodeInput(map['selector'], pulumi.decodeString),
    );
  }
}
