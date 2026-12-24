// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionUrlMapHostRule({
  /// An optional description of this HostRule. Provide this property
  /// when you create the resource.
  final pulumi.Input<String?>? description,

  /// The list of host patterns to match. They must be valid
  /// hostnames, except * will match any string of ([a-z0-9-.]*). In
  /// that case, * must be the first character and must be followed in
  /// the pattern by either - or ..
  required final pulumi.Input<List<String>> hosts,

  /// The name of the PathMatcher to use to match the path portion of
  /// the URL if the hostRule matches the URL's host portion.
  required final pulumi.Input<String> pathMatcher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'hosts': hosts,
      'pathMatcher': pathMatcher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      hosts: pulumi.decodeInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pathMatcher: pulumi.decodeInput(map['pathMatcher'], pulumi.decodeString),
    );
  }
}
