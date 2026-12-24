// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_streamanalytics_output_powerbi_output_powerbi_args_doc}
/// The set of arguments for OutputPowerbi.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_output_powerbi_output_powerbi_args_doc}
class const OutputPowerbiArgs({
  /// The name of the Power BI dataset.
  required final pulumi.Input<String> dataset,

  /// The ID of the Power BI group, this must be a valid UUID.
  required final pulumi.Input<String> groupId,

  /// The name of the Power BI group. Use this property to help remember which specific Power BI group id was used.
  required final pulumi.Input<String> groupName,

  /// The name of the Stream Output. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Stream Analytics Job. Changing this forces a new resource to be created.
  required final pulumi.Input<String> streamAnalyticsJobId,

  /// The name of the Power BI table under the specified dataset.
  required final pulumi.Input<String> table,

  /// The user display name of the user that was used to obtain the refresh token.
  final pulumi.Input<String?>? tokenUserDisplayName,

  /// The user principal name (UPN) of the user that was used to obtain the refresh token.
  final pulumi.Input<String?>? tokenUserPrincipalName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset': dataset,
      'groupId': groupId,
      'groupName': groupName,
      'name': ?name,
      'streamAnalyticsJobId': streamAnalyticsJobId,
      'table': table,
      'tokenUserDisplayName': ?tokenUserDisplayName,
      'tokenUserPrincipalName': ?tokenUserPrincipalName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeInput(map['dataset'], pulumi.decodeString),
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      streamAnalyticsJobId: pulumi.decodeInput(
        map['streamAnalyticsJobId'],
        pulumi.decodeString,
      ),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
      tokenUserDisplayName: pulumi.decodeOptionalInput(
        map['tokenUserDisplayName'],
        pulumi.decodeString,
      ),
      tokenUserPrincipalName: pulumi.decodeOptionalInput(
        map['tokenUserPrincipalName'],
        pulumi.decodeString,
      ),
    );
  }
}
