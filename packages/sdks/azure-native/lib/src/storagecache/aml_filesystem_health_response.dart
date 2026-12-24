// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An indication of AML file system health. Gives more information about health than just that related to provisioning.
class const AmlFilesystemHealthResponse({
  /// List of AML file system health states.
  final pulumi.Input<String?>? state,

  /// Server-defined error code for the AML file system health
  final pulumi.Input<String?>? statusCode,

  /// Describes the health state.
  final pulumi.Input<String?>? statusDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'state': ?state,
      'statusCode': ?statusCode,
      'statusDescription': ?statusDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      statusCode: pulumi.decodeOptionalInput(
        map['statusCode'],
        pulumi.decodeString,
      ),
      statusDescription: pulumi.decodeOptionalInput(
        map['statusDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
