// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const URLMapPathMatcherRouteRuleRouteActionDynamicCompressionPolicy({
  /// Compress text responses using Brotli or gzip compression, based on
  /// the client's Accept-Encoding header.
  /// Possible values are: `AUTOMATIC`, `DISABLED`.
  final pulumi.Input<String?>? compressionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'compressionMode': ?compressionMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compressionMode: pulumi.decodeOptionalInput(
        map['compressionMode'],
        pulumi.decodeString,
      ),
    );
  }
}
