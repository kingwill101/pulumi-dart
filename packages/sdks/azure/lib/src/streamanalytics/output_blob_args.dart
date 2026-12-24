// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'output_blob_serialization.dart';

/// {@template pulumi_streamanalytics_output_blob_output_blob_args_doc}
/// The set of arguments for OutputBlob.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_output_blob_output_blob_args_doc}
class const OutputBlobArgs({
  /// The authentication mode for the Stream Output. Possible values are `Msi` and `ConnectionString`. Defaults to `ConnectionString`.
  final pulumi.Input<String?>? authenticationMode,

  /// The maximum wait time per batch in `hh:mm:ss` e.g. `00:02:00` for two minutes.
  final pulumi.Input<String?>? batchMaxWaitTime,

  /// The minimum number of rows per batch (must be between `0` and `1000000`).
  final pulumi.Input<int?>? batchMinRows,

  /// Determines whether blob blocks are either committed automatically or appended. Possible values are `Append` and `Once`. Defaults to `Append`.
  final pulumi.Input<String?>? blobWriteMode,

  /// The date format. Wherever `{date}` appears in `pathPattern`, the value of this property is used as the date format instead.
  required final pulumi.Input<String> dateFormat,

  /// The name of the Stream Output. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The blob path pattern. Not a regular expression. It represents a pattern against which blob names will be matched to determine whether or not they should be included as input or output to the job.
  required final pulumi.Input<String> pathPattern,

  /// The name of the Resource Group where the Stream Analytics Job exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `serialization` block as defined below.
  required final pulumi.Input<OutputBlobSerialization> serialization,

  /// The Access Key which should be used to connect to this Storage Account.
  final pulumi.Input<String?>? storageAccountKey,

  /// The name of the Storage Account.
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
      'batchMaxWaitTime': ?batchMaxWaitTime,
      'batchMinRows': ?batchMinRows,
      'blobWriteMode': ?blobWriteMode,
      'dateFormat': dateFormat,
      'name': ?name,
      'pathPattern': pathPattern,
      'resourceGroupName': resourceGroupName,
      'serialization':
          pulumi.Input.mapInputValue<
            OutputBlobSerialization,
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
      batchMaxWaitTime: pulumi.decodeOptionalInput(
        map['batchMaxWaitTime'],
        pulumi.decodeString,
      ),
      batchMinRows: pulumi.decodeOptionalInput(
        map['batchMinRows'],
        pulumi.decodeInt,
      ),
      blobWriteMode: pulumi.decodeOptionalInput(
        map['blobWriteMode'],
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
        OutputBlobSerialization.fromMap,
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
