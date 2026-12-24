// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Criteria to match on
class const HttpRouteMatchResponse({
  /// path case sensitive, default is true
  final pulumi.Input<bool?>? caseSensitive,

  /// match on exact path
  final pulumi.Input<String?>? path,

  /// match on all prefix's. Not exact
  final pulumi.Input<String?>? pathSeparatedPrefix,

  /// match on all prefix's. Not exact
  final pulumi.Input<String?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caseSensitive': ?caseSensitive,
      'path': ?path,
      'pathSeparatedPrefix': ?pathSeparatedPrefix,
      'prefix': ?prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caseSensitive: pulumi.decodeOptionalInput(
        map['caseSensitive'],
        pulumi.decodeBool,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      pathSeparatedPrefix: pulumi.decodeOptionalInput(
        map['pathSeparatedPrefix'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
    );
  }
}
