// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionAppSlotSiteConfigCors({
  /// A list of origins which should be able to make cross-origin calls. `*` can be used to allow all calls.
  required final pulumi.Input<List<String>> allowedOrigins,

  /// Are credentials supported?
  final pulumi.Input<bool?>? supportCredentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedOrigins': allowedOrigins,
      'supportCredentials': ?supportCredentials,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedOrigins: pulumi.decodeInput(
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
