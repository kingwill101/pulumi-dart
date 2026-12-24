// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_azure_files_authentication_active_directory.dart';

class const GetAccountAzureFilesAuthentication({
  /// An `activeDirectory` block as documented below.
  required final pulumi.Input<
    List<GetAccountAzureFilesAuthenticationActiveDirectory>
  >
  activeDirectories,

  /// The default share level permissions applied to all users.
  required final pulumi.Input<String> defaultShareLevelPermission,

  /// The directory service used for this Storage Account.
  required final pulumi.Input<String> directoryType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectories':
          pulumi.Input.mapInputValue<
            List<GetAccountAzureFilesAuthenticationActiveDirectory>,
            List<Map<String, dynamic>>
          >(
            activeDirectories,
            (value) =>
                pulumi.Input.encodeList<
                  GetAccountAzureFilesAuthenticationActiveDirectory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultShareLevelPermission': defaultShareLevelPermission,
      'directoryType': directoryType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectories: pulumi.decodeInput(
        map['activeDirectories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccountAzureFilesAuthenticationActiveDirectory.fromMap,
        ),
      ),
      defaultShareLevelPermission: pulumi.decodeInput(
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
