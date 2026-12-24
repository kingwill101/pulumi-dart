// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogTransformerTransformerConfigParseToOcsf({
  /// Specifies the service or process that produces the log events. Allowed values are: `CloudTrail`, `Route53Resolver`, `VPCFlow`, `EKSAudit`, and `AWSWAF`.
  required final pulumi.Input<String> eventSource,

  /// Specifies the version of the OCSF schema to use for the transformed log events. The only allowed value is `V1.1`.
  required final pulumi.Input<String> ocsfVersion,

  /// Specifies the source field to be parsed. The only allowed value is `@message`. If omitted, the whole log message is processed.
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventSource': eventSource,
      'ocsfVersion': ocsfVersion,
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventSource: pulumi.decodeInput(map['eventSource'], pulumi.decodeString),
      ocsfVersion: pulumi.decodeInput(map['ocsfVersion'], pulumi.decodeString),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
