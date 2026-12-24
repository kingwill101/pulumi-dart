// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_adlsgen1_file_data_set_args_doc}
/// The set of arguments for ADLSGen1FileDataSet.
/// {@endtemplate}
/// {@macro pulumi_datashare_adlsgen1_file_data_set_args_doc}
class const ADLSGen1FileDataSetArgs({
  /// The ADLS account name.
  required final pulumi.Input<String> accountName,

  /// The name of the dataSet.
  final pulumi.Input<String?>? dataSetName,

  /// The file name in the ADLS account.
  required final pulumi.Input<String> fileName,

  /// The folder path within the ADLS account.
  required final pulumi.Input<String> folderPath,

  /// Kind of data set.
  /// Expected value is 'AdlsGen1File'.
  required final pulumi.Input<String> kind,

  /// Resource group of ADLS account.
  required final pulumi.Input<String> resourceGroup,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the share to add the data set to.
  required final pulumi.Input<String> shareName,

  /// Subscription id of ADLS account.
  required final pulumi.Input<String> subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'dataSetName': ?dataSetName,
      'fileName': fileName,
      'folderPath': folderPath,
      'kind': kind,
      'resourceGroup': resourceGroup,
      'resourceGroupName': resourceGroupName,
      'shareName': shareName,
      'subscriptionId': subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      dataSetName: pulumi.decodeOptionalInput(
        map['dataSetName'],
        pulumi.decodeString,
      ),
      fileName: pulumi.decodeInput(map['fileName'], pulumi.decodeString),
      folderPath: pulumi.decodeInput(map['folderPath'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      resourceGroup: pulumi.decodeInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeInput(map['shareName'], pulumi.decodeString),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
