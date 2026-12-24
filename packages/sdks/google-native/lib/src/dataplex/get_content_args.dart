// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataplex_v1_get_content_args_doc}
/// Arguments for getContent.
/// {@endtemplate}
/// {@macro pulumi_dataplex_v1_get_content_args_doc}
class const GetContentArgs({
  required final pulumi.Input<String> contentId,
  required final pulumi.Input<String> lakeId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  final pulumi.Input<String?>? view,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentId': contentId,
      'lakeId': lakeId,
      'location': location,
      'project': ?project,
      'view': ?view,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentId: pulumi.decodeInput(map['contentId'], pulumi.decodeString),
      lakeId: pulumi.decodeInput(map['lakeId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      view: pulumi.decodeOptionalInput(map['view'], pulumi.decodeString),
    );
  }
}
