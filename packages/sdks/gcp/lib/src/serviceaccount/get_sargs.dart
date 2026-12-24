// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_serviceaccount_get_s_get_sargs_doc}
/// Arguments for getS.
/// {@endtemplate}
/// {@macro pulumi_serviceaccount_get_s_get_sargs_doc}
class const GetSArgs({
  /// A prefix for filtering. It's applied with the `accountId`.
  final pulumi.Input<String?>? prefix,

  /// The ID of the project. If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// A regular expression for filtering. It's applied with the `email`. Further information about the syntax can be found [here](https://github.com/google/re2/wiki/Syntax).
  final pulumi.Input<String?>? regex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prefix': ?prefix,
      'project': ?project,
      'regex': ?regex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      regex: pulumi.decodeOptionalInput(map['regex'], pulumi.decodeString),
    );
  }
}
