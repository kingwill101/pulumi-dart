// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLinuxFunctionAppSiteConfigCor({
  /// A list of origins that are allowed to make cross-origin calls.
  required final pulumi.Input<List<String>> allowedOrigins,

  /// Are credentials allowed in CORS requests?
  required final pulumi.Input<bool> supportCredentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedOrigins': allowedOrigins,
      'supportCredentials': supportCredentials,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedOrigins: pulumi.decodeInput(
        map['allowedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportCredentials: pulumi.decodeInput(
        map['supportCredentials'],
        pulumi.decodeBool,
      ),
    );
  }
}
