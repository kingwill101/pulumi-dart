// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gallery regional sharing status
class const RegionalSharingStatusResponse({
  /// Details of gallery regional sharing failure.
  final pulumi.Input<String?>? details,

  /// Region name
  final pulumi.Input<String?>? region,

  /// Gallery sharing state in current region
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details': ?details,
      'region': ?region,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeOptionalInput(map['details'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
