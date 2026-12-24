// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_fileshares_get_file_share_usage_data_args_doc}
/// Arguments for getFileShareUsageData.
/// {@endtemplate}
/// {@macro pulumi_fileshares_get_file_share_usage_data_args_doc}
class const GetFileShareUsageDataArgs({
  /// The name of the Azure region.
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': location};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
