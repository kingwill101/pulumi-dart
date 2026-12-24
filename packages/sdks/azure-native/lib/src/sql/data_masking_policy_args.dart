// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_masking_state.dart';

/// {@template pulumi_sql_data_masking_policy_args_doc}
/// The set of arguments for DataMaskingPolicy.
/// {@endtemplate}
/// {@macro pulumi_sql_data_masking_policy_args_doc}
class const DataMaskingPolicyArgs({
  /// The name of the database for which the data masking policy applies.
  final pulumi.Input<String?>? dataMaskingPolicyName,

  /// The state of the data masking policy.
  required final pulumi.Input<DataMaskingState> dataMaskingState,

  /// The name of the database.
  required final pulumi.Input<String> databaseName,

  /// The list of the exempt principals. Specifies the semicolon-separated list of database users for which the data masking policy does not apply. The specified users receive data results without masking for all of the database queries.
  final pulumi.Input<String?>? exemptPrincipals,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataMaskingPolicyName': ?dataMaskingPolicyName,
      'dataMaskingState': pulumi.Input.mapInputValue<DataMaskingState, String>(
        dataMaskingState,
        (value) => value.wireValue,
      ),
      'databaseName': databaseName,
      'exemptPrincipals': ?exemptPrincipals,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataMaskingPolicyName: pulumi.decodeOptionalInput(
        map['dataMaskingPolicyName'],
        pulumi.decodeString,
      ),
      dataMaskingState: pulumi.decodeEnumInput(
        map['dataMaskingState'],
        DataMaskingState.fromValue,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      exemptPrincipals: pulumi.decodeOptionalInput(
        map['exemptPrincipals'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
    );
  }
}
