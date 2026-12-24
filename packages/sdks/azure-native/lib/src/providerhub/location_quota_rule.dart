// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LocationQuotaRule({
  /// The location.
  final pulumi.Input<String?>? location,

  /// The policy.
  final pulumi.Input<dynamic>? policy,

  /// The quota id.
  final pulumi.Input<String?>? quotaId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'policy': ?policy,
      'quotaId': ?quotaId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalInput(map['policy'], (value) => value),
      quotaId: pulumi.decodeOptionalInput(map['quotaId'], pulumi.decodeString),
    );
  }
}
