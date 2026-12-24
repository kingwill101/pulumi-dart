// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_quicksight_folder_membership_folder_membership_args_doc}
/// The set of arguments for FolderMembership.
/// {@endtemplate}
/// {@macro pulumi_quicksight_folder_membership_folder_membership_args_doc}
class const FolderMembershipArgs({
  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// Identifier for the folder.
  required final pulumi.Input<String> folderId,

  /// ID of the asset (the dashboard, analysis, or dataset).
  required final pulumi.Input<String> memberId,

  /// Type of the member. Valid values are `ANALYSIS`, `DASHBOARD`, and `DATASET`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> memberType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountId': ?awsAccountId,
      'folderId': folderId,
      'memberId': memberId,
      'memberType': memberType,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      folderId: pulumi.decodeInput(map['folderId'], pulumi.decodeString),
      memberId: pulumi.decodeInput(map['memberId'], pulumi.decodeString),
      memberType: pulumi.decodeInput(map['memberType'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
