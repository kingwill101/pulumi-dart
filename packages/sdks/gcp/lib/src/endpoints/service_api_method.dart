// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceApiMethod({
  /// The simple name of the endpoint as described in the config.
  final pulumi.Input<String?>? name,

  /// The type URL for the request to this API.
  final pulumi.Input<String?>? requestType,

  /// The type URL for the response from this API.
  final pulumi.Input<String?>? responseType,

  /// `SYNTAX_PROTO2` or `SYNTAX_PROTO3`.
  final pulumi.Input<String?>? syntax,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'requestType': ?requestType,
      'responseType': ?responseType,
      'syntax': ?syntax,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      requestType: pulumi.decodeOptionalInput(
        map['requestType'],
        pulumi.decodeString,
      ),
      responseType: pulumi.decodeOptionalInput(
        map['responseType'],
        pulumi.decodeString,
      ),
      syntax: pulumi.decodeOptionalInput(map['syntax'], pulumi.decodeString),
    );
  }
}
