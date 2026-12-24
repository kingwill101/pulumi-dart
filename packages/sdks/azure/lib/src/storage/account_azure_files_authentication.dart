// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_azure_files_authentication_active_directory.dart';

class const AccountAzureFilesAuthentication({
  /// A `activeDirectory` block as defined below. Required when `directoryType` is `AD`.
  final pulumi.Input<AccountAzureFilesAuthenticationActiveDirectory?>?
  activeDirectory,

  /// Specifies the default share level permissions applied to all users. Possible values are `StorageFileDataSmbShareReader`, `StorageFileDataSmbShareContributor`, `StorageFileDataSmbShareElevatedContributor`, or `None`. Defaults to `None`.
  final pulumi.Input<String?>? defaultShareLevelPermission,

  /// Specifies the directory service used. Possible values are `AADDS`, `AD` and `AADKERB`.
  required final pulumi.Input<String> directoryType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            AccountAzureFilesAuthenticationActiveDirectory,
            Map<String, dynamic>
          >(activeDirectory, (value) => value.toMap()),
      'defaultShareLevelPermission': ?defaultShareLevelPermission,
      'directoryType': directoryType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectory: pulumi.decodeOptionalObjectInput(
        map['activeDirectory'],
        AccountAzureFilesAuthenticationActiveDirectory.fromMap,
      ),
      defaultShareLevelPermission: pulumi.decodeOptionalInput(
        map['defaultShareLevelPermission'],
        pulumi.decodeString,
      ),
      directoryType: pulumi.decodeInput(
        map['directoryType'],
        pulumi.decodeString,
      ),
    );
  }
}
