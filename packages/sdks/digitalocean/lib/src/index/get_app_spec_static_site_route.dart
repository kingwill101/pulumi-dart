// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAppSpecStaticSiteRoute({
  /// Paths must start with `/` and must be unique within the app.
  final pulumi.Input<String?>? path,

  /// An optional flag to preserve the path that is forwarded to the backend service.
  final pulumi.Input<bool?>? preservePathPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'path': ?path,
      'preservePathPrefix': ?preservePathPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      preservePathPrefix: pulumi.decodeOptionalInput(
        map['preservePathPrefix'],
        pulumi.decodeBool,
      ),
    );
  }
}
