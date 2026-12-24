// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudresourcemanager_v1_get_lien_args_doc}
/// Arguments for getLien.
/// {@endtemplate}
/// {@macro pulumi_cloudresourcemanager_v1_get_lien_args_doc}
class const GetLienArgs({required final pulumi.Input<String> lienId}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lienId': lienId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(lienId: pulumi.decodeInput(map['lienId'], pulumi.decodeString));
  }
}
