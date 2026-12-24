// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource creation begin.
class const ResourceTypeExtensionOptionsResourceCreationBeginResponse({
  /// The request.
  final pulumi.Input<List<String>?>? request,

  /// The response.
  final pulumi.Input<List<String>?>? response,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'request': ?request, 'response': ?response};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      request: pulumi.decodeOptionalInput(
        map['request'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      response: pulumi.decodeOptionalInput(
        map['response'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
