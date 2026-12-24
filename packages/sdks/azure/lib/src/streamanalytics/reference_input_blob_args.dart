// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reference_input_blob_serialization.dart';

/// {@template pulumi_streamanalytics_reference_input_blob_reference_input_blob_args_doc}
/// The set of arguments for ReferenceInputBlob.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_reference_input_blob_reference_input_blob_args_doc}
class const ReferenceInputBlobArgs({
  /// The authentication mode for the Stream Analytics Reference Input. Possible values are `Msi` and `ConnectionString`. Defaults to `ConnectionString`.
  final pulumi.Input<String?>? authenticationMode,

  /// The date format. Wherever `{date}` appears in `pathPattern`, the value of this property is used as the date format instead.
  required final pulumi.Input<String> dateFormat,

  /// The name of the Reference Input Blob. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The blob path pattern. Not a regular expression. It represents a pattern against which blob names will be matched to determine whether or not they should be included as input or output to the job.
  required final pulumi.Input<String> pathPattern,

  /// The name of the Resource Group where the Stream Analytics Job exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `serialization` block as defined below.
  required final pulumi.Input<ReferenceInputBlobSerialization> serialization,

  /// The Access Key which should be used to connect to this Storage Account. Required if `authenticationMode` is `ConnectionString`.
  final pulumi.Input<String?>? storageAccountKey,

  /// The name of the Storage Account that has the blob container with reference data.
  required final pulumi.Input<String> storageAccountName,

  /// The name of the Container within the Storage Account.
  required final pulumi.Input<String> storageContainerName,

  /// The name of the Stream Analytics Job. Changing this forces a new resource to be created.
  required final pulumi.Input<String> streamAnalyticsJobName,

  /// The time format. Wherever `{time}` appears in `pathPattern`, the value of this property is used as the time format instead.
  required final pulumi.Input<String> timeFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMode': ?authenticationMode,
      'dateFormat': dateFormat,
      'name': ?name,
      'pathPattern': pathPattern,
      'resourceGroupName': resourceGroupName,
      'serialization':
          pulumi.Input.mapInputValue<
            ReferenceInputBlobSerialization,
            Map<String, dynamic>
          >(serialization, (value) => value.toMap()),
      'storageAccountKey': ?storageAccountKey,
      'storageAccountName': storageAccountName,
      'storageContainerName': storageContainerName,
      'streamAnalyticsJobName': streamAnalyticsJobName,
      'timeFormat': timeFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMode: pulumi.decodeOptionalInput(
        map['authenticationMode'],
        pulumi.decodeString,
      ),
      dateFormat: pulumi.decodeInput(map['dateFormat'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pathPattern: pulumi.decodeInput(map['pathPattern'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serialization: pulumi.decodeObjectInput(
        map['serialization'],
        ReferenceInputBlobSerialization.fromMap,
      ),
      storageAccountKey: pulumi.decodeOptionalInput(
        map['storageAccountKey'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      storageContainerName: pulumi.decodeInput(
        map['storageContainerName'],
        pulumi.decodeString,
      ),
      streamAnalyticsJobName: pulumi.decodeInput(
        map['streamAnalyticsJobName'],
        pulumi.decodeString,
      ),
      timeFormat: pulumi.decodeInput(map['timeFormat'], pulumi.decodeString),
    );
  }
}
