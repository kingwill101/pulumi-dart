// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_server_full_resource_names.dart';
import 'central_server_full_resource_names.dart';
import 'database_server_full_resource_names.dart';
import 'shared_storage_resource_names.dart';

/// The resource name object where the specified values will be full resource names of the corresponding resources in a three tier SAP system.
class const ThreeTierFullResourceNames({
  /// The full resource names object for application layer resources. The number of entries in this list should be equal to the number VMs to be created for application layer.
  final pulumi.Input<ApplicationServerFullResourceNames?>? applicationServer,

  /// The full resource names object for central server layer resources.
  final pulumi.Input<CentralServerFullResourceNames?>? centralServer,

  /// The full resource names object for database layer resources. The number of entries in this list should be equal to the number VMs to be created for database layer.
  final pulumi.Input<DatabaseServerFullResourceNames?>? databaseServer,

  /// The pattern type to be used for resource naming.
  /// Expected value is 'FullResourceName'.
  required final pulumi.Input<String> namingPatternType,

  /// The resource names object for shared storage.
  final pulumi.Input<SharedStorageResourceNames?>? sharedStorage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationServer':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationServerFullResourceNames,
            Map<String, dynamic>
          >(applicationServer, (value) => value.toMap()),
      'centralServer':
          ?pulumi.Input.mapOptionalInputValue<
            CentralServerFullResourceNames,
            Map<String, dynamic>
          >(centralServer, (value) => value.toMap()),
      'databaseServer':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseServerFullResourceNames,
            Map<String, dynamic>
          >(databaseServer, (value) => value.toMap()),
      'namingPatternType': namingPatternType,
      'sharedStorage':
          ?pulumi.Input.mapOptionalInputValue<
            SharedStorageResourceNames,
            Map<String, dynamic>
          >(sharedStorage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationServer: pulumi.decodeOptionalObjectInput(
        map['applicationServer'],
        ApplicationServerFullResourceNames.fromMap,
      ),
      centralServer: pulumi.decodeOptionalObjectInput(
        map['centralServer'],
        CentralServerFullResourceNames.fromMap,
      ),
      databaseServer: pulumi.decodeOptionalObjectInput(
        map['databaseServer'],
        DatabaseServerFullResourceNames.fromMap,
      ),
      namingPatternType: pulumi.decodeInput(
        map['namingPatternType'],
        pulumi.decodeString,
      ),
      sharedStorage: pulumi.decodeOptionalObjectInput(
        map['sharedStorage'],
        SharedStorageResourceNames.fromMap,
      ),
    );
  }
}
