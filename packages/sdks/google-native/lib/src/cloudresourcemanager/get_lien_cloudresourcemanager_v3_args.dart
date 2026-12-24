// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudresourcemanager_v3_get_lien_cloudresourcemanager_v3_args_doc}
/// Arguments for getLien.
/// {@endtemplate}
/// {@macro pulumi_cloudresourcemanager_v3_get_lien_cloudresourcemanager_v3_args_doc}
class const GetLienCloudresourcemanagerV3Args({
  required final pulumi.Input<String> lienId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lienId': lienId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(lienId: pulumi.decodeInput(map['lienId'], pulumi.decodeString));
  }
}
