// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'uefi_key_response.dart';

/// Additional UEFI key signatures that will be added to the image in addition to the signature templates
class const UefiKeySignaturesResponse({
  /// The database of UEFI keys for this image version.
  final pulumi.Input<List<UefiKeyResponse>?>? db,

  /// The database of revoked UEFI keys for this image version.
  final pulumi.Input<List<UefiKeyResponse>?>? dbx,

  /// The Key Encryption Keys of this image version.
  final pulumi.Input<List<UefiKeyResponse>?>? kek,

  /// The Platform Key of this image version.
  final pulumi.Input<UefiKeyResponse?>? pk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'db':
          ?pulumi.Input.mapOptionalInputValue<
            List<UefiKeyResponse>,
            List<Map<String, dynamic>>
          >(
            db,
            (value) =>
                pulumi.Input.encodeList<UefiKeyResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'dbx':
          ?pulumi.Input.mapOptionalInputValue<
            List<UefiKeyResponse>,
            List<Map<String, dynamic>>
          >(
            dbx,
            (value) =>
                pulumi.Input.encodeList<UefiKeyResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'kek':
          ?pulumi.Input.mapOptionalInputValue<
            List<UefiKeyResponse>,
            List<Map<String, dynamic>>
          >(
            kek,
            (value) =>
                pulumi.Input.encodeList<UefiKeyResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'pk':
          ?pulumi.Input.mapOptionalInputValue<
            UefiKeyResponse,
            Map<String, dynamic>
          >(pk, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      db: pulumi.decodeOptionalInput(
        map['db'],
        (value) => pulumi.decodeObjectList(value, UefiKeyResponse.fromMap),
      ),
      dbx: pulumi.decodeOptionalInput(
        map['dbx'],
        (value) => pulumi.decodeObjectList(value, UefiKeyResponse.fromMap),
      ),
      kek: pulumi.decodeOptionalInput(
        map['kek'],
        (value) => pulumi.decodeObjectList(value, UefiKeyResponse.fromMap),
      ),
      pk: pulumi.decodeOptionalObjectInput(map['pk'], UefiKeyResponse.fromMap),
    );
  }
}
