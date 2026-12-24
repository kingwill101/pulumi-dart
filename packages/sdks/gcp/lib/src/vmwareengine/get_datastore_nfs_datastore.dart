// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_datastore_nfs_datastore_google_file_service.dart';
import 'get_datastore_nfs_datastore_third_party_file_service.dart';

class const GetDatastoreNfsDatastore({
  /// Google service file service configuration
  required final pulumi.Input<List<GetDatastoreNfsDatastoreGoogleFileService>>
  googleFileServices,

  /// Third party file service configuration
  required final pulumi.Input<
    List<GetDatastoreNfsDatastoreThirdPartyFileService>
  >
  thirdPartyFileServices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'googleFileServices':
          pulumi.Input.mapInputValue<
            List<GetDatastoreNfsDatastoreGoogleFileService>,
            List<Map<String, dynamic>>
          >(
            googleFileServices,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatastoreNfsDatastoreGoogleFileService,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'thirdPartyFileServices':
          pulumi.Input.mapInputValue<
            List<GetDatastoreNfsDatastoreThirdPartyFileService>,
            List<Map<String, dynamic>>
          >(
            thirdPartyFileServices,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatastoreNfsDatastoreThirdPartyFileService,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      googleFileServices: pulumi.decodeInput(
        map['googleFileServices'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatastoreNfsDatastoreGoogleFileService.fromMap,
        ),
      ),
      thirdPartyFileServices: pulumi.decodeInput(
        map['thirdPartyFileServices'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatastoreNfsDatastoreThirdPartyFileService.fromMap,
        ),
      ),
    );
  }
}
