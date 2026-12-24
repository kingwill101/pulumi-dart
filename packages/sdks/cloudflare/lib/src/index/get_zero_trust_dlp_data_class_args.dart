// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_dlp_data_class_get_zero_trust_dlp_data_class_args_doc}
/// Arguments for getZeroTrustDlpDataClass.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_dlp_data_class_get_zero_trust_dlp_data_class_args_doc}
class const GetZeroTrustDlpDataClassArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<String> dataClassId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'dataClassId': dataClassId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      dataClassId: pulumi.decodeInput(map['dataClassId'], pulumi.decodeString),
    );
  }
}
