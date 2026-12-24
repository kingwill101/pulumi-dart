// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datastore_nfs_datastore_google_file_service.dart';
import 'datastore_nfs_datastore_third_party_file_service.dart';

class const DatastoreNfsDatastore({
  /// Google service file service configuration
  /// Structure is documented below.
  final pulumi.Input<DatastoreNfsDatastoreGoogleFileService?>?
  googleFileService,

  /// Third party file service configuration
  /// Structure is documented below.
  final pulumi.Input<DatastoreNfsDatastoreThirdPartyFileService?>?
  thirdPartyFileService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'googleFileService':
          ?pulumi.Input.mapOptionalInputValue<
            DatastoreNfsDatastoreGoogleFileService,
            Map<String, dynamic>
          >(googleFileService, (value) => value.toMap()),
      'thirdPartyFileService':
          ?pulumi.Input.mapOptionalInputValue<
            DatastoreNfsDatastoreThirdPartyFileService,
            Map<String, dynamic>
          >(thirdPartyFileService, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      googleFileService: pulumi.decodeOptionalObjectInput(
        map['googleFileService'],
        DatastoreNfsDatastoreGoogleFileService.fromMap,
      ),
      thirdPartyFileService: pulumi.decodeOptionalObjectInput(
        map['thirdPartyFileService'],
        DatastoreNfsDatastoreThirdPartyFileService.fromMap,
      ),
    );
  }
}
