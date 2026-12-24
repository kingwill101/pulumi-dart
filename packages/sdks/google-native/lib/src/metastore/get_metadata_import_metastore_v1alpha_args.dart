// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_metastore_v1alpha_get_metadata_import_metastore_v1alpha_args_doc}
/// Arguments for getMetadataImport.
/// {@endtemplate}
/// {@macro pulumi_metastore_v1alpha_get_metadata_import_metastore_v1alpha_args_doc}
class const GetMetadataImportMetastoreV1alphaArgs({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> metadataImportId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> serviceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'metadataImportId': metadataImportId,
      'project': ?project,
      'serviceId': serviceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      metadataImportId: pulumi.decodeInput(
        map['metadataImportId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceId: pulumi.decodeInput(map['serviceId'], pulumi.decodeString),
    );
  }
}
