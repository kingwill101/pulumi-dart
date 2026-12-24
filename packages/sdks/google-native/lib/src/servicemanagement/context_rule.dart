// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A context rule provides information about the context for an individual API element.
class const ContextRule({
  /// A list of full type names or extension IDs of extensions allowed in grpc side channel from client to backend.
  final pulumi.Input<List<String>?>? allowedRequestExtensions,

  /// A list of full type names or extension IDs of extensions allowed in grpc side channel from backend to client.
  final pulumi.Input<List<String>?>? allowedResponseExtensions,

  /// A list of full type names of provided contexts.
  final pulumi.Input<List<String>?>? provided,

  /// A list of full type names of requested contexts.
  final pulumi.Input<List<String>?>? requested,

  /// Selects the methods to which this rule applies. Refer to selector for syntax details.
  final pulumi.Input<String?>? selector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedRequestExtensions': ?allowedRequestExtensions,
      'allowedResponseExtensions': ?allowedResponseExtensions,
      'provided': ?provided,
      'requested': ?requested,
      'selector': ?selector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedRequestExtensions: pulumi.decodeOptionalInput(
        map['allowedRequestExtensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedResponseExtensions: pulumi.decodeOptionalInput(
        map['allowedResponseExtensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provided: pulumi.decodeOptionalInput(
        map['provided'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      requested: pulumi.decodeOptionalInput(
        map['requested'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      selector: pulumi.decodeOptionalInput(
        map['selector'],
        pulumi.decodeString,
      ),
    );
  }
}
