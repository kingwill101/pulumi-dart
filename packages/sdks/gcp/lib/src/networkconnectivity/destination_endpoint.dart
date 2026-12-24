// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DestinationEndpoint({
  /// The ASN of the remote IP prefix.
  required final pulumi.Input<String> asn,

  /// The CSP of the remote IP prefix.
  required final pulumi.Input<String> csp,

  /// (Output)
  /// The state of the DestinationEndpoint resource.
  final pulumi.Input<String?>? state,

  /// (Output)
  /// Time when the DestinationEndpoint resource was updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': asn,
      'csp': csp,
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeInput(map['asn'], pulumi.decodeString),
      csp: pulumi.decodeInput(map['csp'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
