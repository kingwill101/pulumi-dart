// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dlp_v2_get_stored_info_type_args_doc}
/// Arguments for getStoredInfoType.
/// {@endtemplate}
/// {@macro pulumi_dlp_v2_get_stored_info_type_args_doc}
class const GetStoredInfoTypeArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> storedInfoTypeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'storedInfoTypeId': storedInfoTypeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      storedInfoTypeId: pulumi.decodeInput(
        map['storedInfoTypeId'],
        pulumi.decodeString,
      ),
    );
  }
}
