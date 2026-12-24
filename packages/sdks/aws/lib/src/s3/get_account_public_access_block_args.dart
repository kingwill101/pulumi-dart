// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_s3_get_account_public_access_block_get_account_public_access_block_args_doc}
/// Arguments for getAccountPublicAccessBlock.
/// {@endtemplate}
/// {@macro pulumi_s3_get_account_public_access_block_get_account_public_access_block_args_doc}
class const GetAccountPublicAccessBlockArgs({
  /// AWS account ID to configure. Defaults to automatically determined account ID of the AWS provider.
  final pulumi.Input<String?>? accountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
    );
  }
}
