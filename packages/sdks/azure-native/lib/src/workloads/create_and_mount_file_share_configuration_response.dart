// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the file share configuration where the transport directory fileshare is created and mounted as a part of the create infra flow. Please pre-create the resource group you intend to place the transport directory in. The storage account and fileshare will be auto-created by the ACSS and doesn't need to be pre-created.
class const CreateAndMountFileShareConfigurationResponse({
  /// The type of file share config.
  /// Expected value is 'CreateAndMount'.
  required final pulumi.Input<String> configurationType,

  /// The name of transport file share resource group. This should be pre created by the customer. The app rg is used in case of missing input.
  final pulumi.Input<String?>? resourceGroup,

  /// The name of file share storage account name . A custom name is used in case of missing input.
  final pulumi.Input<String?>? storageAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationType': configurationType,
      'resourceGroup': ?resourceGroup,
      'storageAccountName': ?storageAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationType: pulumi.decodeInput(
        map['configurationType'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptionalInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
