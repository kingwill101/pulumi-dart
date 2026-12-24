// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source.dart';

/// {@template pulumi_firebaserules_v1_ruleset_args_doc}
/// The set of arguments for Ruleset.
/// {@endtemplate}
/// {@macro pulumi_firebaserules_v1_ruleset_args_doc}
class const RulesetArgs({
  final pulumi.Input<String?>? project,

  /// `Source` for the `Ruleset`.
  required final pulumi.Input<Source> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'source': pulumi.Input.mapInputValue<Source, Map<String, dynamic>>(
        source,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      source: pulumi.decodeObjectInput(map['source'], Source.fromMap),
    );
  }
}
