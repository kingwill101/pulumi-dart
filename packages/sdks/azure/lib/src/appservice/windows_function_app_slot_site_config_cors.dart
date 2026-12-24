// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsFunctionAppSlotSiteConfigCors({
  /// Specifies a list of origins that should be allowed to make cross-origin calls.
  final pulumi.Input<List<String>?>? allowedOrigins,

  /// Are credentials allowed in CORS requests? Defaults to `false`.
  final pulumi.Input<bool?>? supportCredentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedOrigins': ?allowedOrigins,
      'supportCredentials': ?supportCredentials,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedOrigins: pulumi.decodeOptionalInput(
        map['allowedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportCredentials: pulumi.decodeOptionalInput(
        map['supportCredentials'],
        pulumi.decodeBool,
      ),
    );
  }
}
