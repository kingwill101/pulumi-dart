// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_controls_security_control_definition.dart';

/// Result data returned by getSecurityControls.
class const GetSecurityControlsResult({
  final String? region,

  /// List of controls. See below for details.
  final List<GetSecurityControlsSecurityControlDefinition>?
  securityControlDefinitions,
  final String? standardsArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'securityControlDefinitions': ?switch (securityControlDefinitions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSecurityControlsSecurityControlDefinition,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'standardsArn': ?standardsArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      securityControlDefinitions: pulumi.decodeOptional(
        map['securityControlDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityControlsSecurityControlDefinition.fromMap,
        ),
      ),
      standardsArn: pulumi.decodeOptional(
        map['standardsArn'],
        pulumi.decodeString,
      ),
    );
  }
}
