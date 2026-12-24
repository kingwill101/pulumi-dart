// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_contentwarehouse_v1_get_synonym_set_args_doc}
/// Arguments for getSynonymSet.
/// {@endtemplate}
/// {@macro pulumi_contentwarehouse_v1_get_synonym_set_args_doc}
class const GetSynonymSetArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> synonymSetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'synonymSetId': synonymSetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      synonymSetId: pulumi.decodeInput(
        map['synonymSetId'],
        pulumi.decodeString,
      ),
    );
  }
}
