// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_baremetalsolution_v2_get_nfs_share_args_doc}
/// Arguments for getNfsShare.
/// {@endtemplate}
/// {@macro pulumi_baremetalsolution_v2_get_nfs_share_args_doc}
class const GetNfsShareArgs({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> nfsShareId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'nfsShareId': nfsShareId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      nfsShareId: pulumi.decodeInput(map['nfsShareId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
