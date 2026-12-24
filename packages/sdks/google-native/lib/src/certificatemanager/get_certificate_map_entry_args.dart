// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_certificatemanager_v1_get_certificate_map_entry_args_doc}
/// Arguments for getCertificateMapEntry.
/// {@endtemplate}
/// {@macro pulumi_certificatemanager_v1_get_certificate_map_entry_args_doc}
class const GetCertificateMapEntryArgs({
  required final pulumi.Input<String> certificateMapEntryId,
  required final pulumi.Input<String> certificateMapId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateMapEntryId': certificateMapEntryId,
      'certificateMapId': certificateMapId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateMapEntryId: pulumi.decodeInput(
        map['certificateMapEntryId'],
        pulumi.decodeString,
      ),
      certificateMapId: pulumi.decodeInput(
        map['certificateMapId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
