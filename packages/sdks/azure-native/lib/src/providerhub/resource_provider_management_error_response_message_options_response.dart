// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Options for error response messages.
class const ResourceProviderManagementErrorResponseMessageOptionsResponse({
  /// Type of server failure response message.
  final pulumi.Input<String?>? serverFailureResponseMessageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serverFailureResponseMessageType': ?serverFailureResponseMessageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serverFailureResponseMessageType: pulumi.decodeOptionalInput(
        map['serverFailureResponseMessageType'],
        pulumi.decodeString,
      ),
    );
  }
}
