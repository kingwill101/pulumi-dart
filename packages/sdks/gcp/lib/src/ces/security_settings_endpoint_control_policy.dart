// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecuritySettingsEndpointControlPolicy({
  /// Optional. The allowed HTTP(s) origins that tools in the App are able to directly call.
  final pulumi.Input<List<String>?>? allowedOrigins,

  /// Optional. The scope in which this policy's allowedOrigins list is enforced.
  /// Possible values are: `ENFORCEMENT_SCOPE_UNSPECIFIED`, `VPCSC_ONLY`, `ALWAYS`.
  final pulumi.Input<String?>? enforcementScope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedOrigins': ?allowedOrigins,
      'enforcementScope': ?enforcementScope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedOrigins: pulumi.decodeOptionalInput(
        map['allowedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enforcementScope: pulumi.decodeOptionalInput(
        map['enforcementScope'],
        pulumi.decodeString,
      ),
    );
  }
}
