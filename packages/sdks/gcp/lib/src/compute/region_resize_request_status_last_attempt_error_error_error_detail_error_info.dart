// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailErrorInfo({
  /// (Output)
  /// The logical grouping to which the "reason" belongs. The error domain is typically the registered service name of the tool or product that generates the error. Example: "pubsub.googleapis.com".
  final pulumi.Input<String?>? domain,

  /// (Output)
  /// Additional structured details about this error.
  final pulumi.Input<Map<String, String>?>? metadatas,

  /// (Output)
  /// The reason of the error. This is a constant value that identifies the proximate cause of the error. Error reasons are unique within a particular domain of errors.
  final pulumi.Input<String?>? reason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': ?domain,
      'metadatas': ?metadatas,
      'reason': ?reason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      metadatas: pulumi.decodeOptionalInput(
        map['metadatas'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
    );
  }
}
