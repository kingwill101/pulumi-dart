// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'https_trigger_security_level.dart';

/// Describes HttpsTrigger, could be used to connect web hooks to function.
class const HttpsTrigger({
  /// The security level for the function.
  final pulumi.Input<HttpsTriggerSecurityLevel?>? securityLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'securityLevel':
          ?pulumi.Input.mapOptionalInputValue<
            HttpsTriggerSecurityLevel,
            String
          >(securityLevel, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      securityLevel: pulumi.decodeEnumOptionalInput(
        map['securityLevel'],
        HttpsTriggerSecurityLevel.fromValue,
      ),
    );
  }
}
