// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of FunctionAssociation
class const FunctionAssociationResponse({
  /// The event type of the function, either ``viewer-request`` or ``viewer-response``. You cannot use origin-facing event types (``origin-request`` and ``origin-response``) with a CloudFront function.
  final pulumi.Input<String?>? eventType,

  /// The Amazon Resource Name (ARN) of the function.
  final pulumi.Input<String?>? functionARN,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventType': ?eventType,
      'functionARN': ?functionARN,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventType: pulumi.decodeOptionalInput(
        map['eventType'],
        pulumi.decodeString,
      ),
      functionARN: pulumi.decodeOptionalInput(
        map['functionARN'],
        pulumi.decodeString,
      ),
    );
  }
}
