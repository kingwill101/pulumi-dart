// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_info.dart';
import 'function_type.dart';
import 'identity.dart';
import 'input_type.dart';
import 'job_storage_account.dart';
import 'output_type.dart';
import 'sku.dart';
import 'transformation.dart';

/// {@template pulumi_streamanalytics_streaming_job_args_doc}
/// The set of arguments for StreamingJob.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_streaming_job_args_doc}
class const StreamingJobArgs({
  /// The cluster which streaming jobs will run on.
  final pulumi.Input<ClusterInfo?>? cluster,

  /// Controls certain runtime behaviors of the streaming job.
  final pulumi.Input<dynamic>? compatibilityLevel,

  /// Valid values are JobStorageAccount and SystemAccount. If set to JobStorageAccount, this requires the user to also specify jobStorageAccount property. .
  final pulumi.Input<dynamic>? contentStoragePolicy,

  /// The data locale of the stream analytics job. Value should be the name of a supported .NET Culture from the set https://msdn.microsoft.com/en-us/library/system.globalization.culturetypes(v=vs.110).aspx. Defaults to 'en-US' if none specified.
  final pulumi.Input<String?>? dataLocale,

  /// The maximum tolerable delay in seconds where events arriving late could be included.  Supported range is -1 to 1814399 (20.23:59:59 days) and -1 is used to specify wait indefinitely. If the property is absent, it is interpreted to have a value of -1.
  final pulumi.Input<int?>? eventsLateArrivalMaxDelayInSeconds,

  /// The maximum tolerable delay in seconds where out-of-order events can be adjusted to be back in order.
  final pulumi.Input<int?>? eventsOutOfOrderMaxDelayInSeconds,

  /// Indicates the policy to apply to events that arrive out of order in the input event stream.
  final pulumi.Input<dynamic>? eventsOutOfOrderPolicy,

  /// A list of one or more functions for the streaming job. The name property for each function is required when specifying this property in a PUT request. This property cannot be modify via a PATCH operation. You must use the PATCH API available for the individual transformation.
  final pulumi.Input<List<FunctionType>?>? functions,

  /// Describes the system-assigned managed identity assigned to this job that can be used to authenticate with inputs and outputs.
  final pulumi.Input<Identity?>? identity,

  /// A list of one or more inputs to the streaming job. The name property for each input is required when specifying this property in a PUT request. This property cannot be modify via a PATCH operation. You must use the PATCH API available for the individual input.
  final pulumi.Input<List<InputType>?>? inputs,

  /// The name of the streaming job.
  final pulumi.Input<String?>? jobName,

  /// The properties that are associated with an Azure Storage account with MSI
  final pulumi.Input<JobStorageAccount?>? jobStorageAccount,

  /// Describes the type of the job. Valid modes are `Cloud` and 'Edge'.
  final pulumi.Input<dynamic>? jobType,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Indicates the policy to apply to events that arrive at the output and cannot be written to the external storage due to being malformed (missing column values, column values of wrong type or size).
  final pulumi.Input<dynamic>? outputErrorPolicy,

  /// This property should only be utilized when it is desired that the job be started immediately upon creation. Value may be JobStartTime, CustomTime, or LastOutputEventTime to indicate whether the starting point of the output event stream should start whenever the job is started, start at a custom user time stamp specified via the outputStartTime property, or start from the last event output time.
  final pulumi.Input<dynamic>? outputStartMode,

  /// Value is either an ISO-8601 formatted time stamp that indicates the starting point of the output event stream, or null to indicate that the output event stream will start whenever the streaming job is started. This property must have a value if outputStartMode is set to CustomTime.
  final pulumi.Input<String?>? outputStartTime,

  /// A list of one or more outputs for the streaming job. The name property for each output is required when specifying this property in a PUT request. This property cannot be modify via a PATCH operation. You must use the PATCH API available for the individual output.
  final pulumi.Input<List<OutputType>?>? outputs,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Describes the SKU of the streaming job. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<Sku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Indicates the query and the number of streaming units to use for the streaming job. The name property of the transformation is required when specifying this property in a PUT request. This property cannot be modify via a PATCH operation. You must use the PATCH API available for the individual transformation.
  final pulumi.Input<Transformation?>? transformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cluster':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterInfo,
            Map<String, dynamic>
          >(cluster, (value) => value.toMap()),
      'compatibilityLevel': ?compatibilityLevel,
      'contentStoragePolicy': ?contentStoragePolicy,
      'dataLocale': ?dataLocale,
      'eventsLateArrivalMaxDelayInSeconds': ?eventsLateArrivalMaxDelayInSeconds,
      'eventsOutOfOrderMaxDelayInSeconds': ?eventsOutOfOrderMaxDelayInSeconds,
      'eventsOutOfOrderPolicy': ?eventsOutOfOrderPolicy,
      'functions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FunctionType>,
            List<Map<String, dynamic>>
          >(
            functions,
            (value) =>
                pulumi.Input.encodeList<FunctionType, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'inputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<InputType>,
            List<Map<String, dynamic>>
          >(
            inputs,
            (value) => pulumi.Input.encodeList<InputType, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'jobName': ?jobName,
      'jobStorageAccount':
          ?pulumi.Input.mapOptionalInputValue<
            JobStorageAccount,
            Map<String, dynamic>
          >(jobStorageAccount, (value) => value.toMap()),
      'jobType': ?jobType,
      'location': ?location,
      'outputErrorPolicy': ?outputErrorPolicy,
      'outputStartMode': ?outputStartMode,
      'outputStartTime': ?outputStartTime,
      'outputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<OutputType>,
            List<Map<String, dynamic>>
          >(
            outputs,
            (value) =>
                pulumi.Input.encodeList<OutputType, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'resourceGroupName': resourceGroupName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
      'transformation':
          ?pulumi.Input.mapOptionalInputValue<
            Transformation,
            Map<String, dynamic>
          >(transformation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cluster: pulumi.decodeOptionalObjectInput(
        map['cluster'],
        ClusterInfo.fromMap,
      ),
      compatibilityLevel: pulumi.decodeOptionalInput(
        map['compatibilityLevel'],
        (value) => value,
      ),
      contentStoragePolicy: pulumi.decodeOptionalInput(
        map['contentStoragePolicy'],
        (value) => value,
      ),
      dataLocale: pulumi.decodeOptionalInput(
        map['dataLocale'],
        pulumi.decodeString,
      ),
      eventsLateArrivalMaxDelayInSeconds: pulumi.decodeOptionalInput(
        map['eventsLateArrivalMaxDelayInSeconds'],
        pulumi.decodeInt,
      ),
      eventsOutOfOrderMaxDelayInSeconds: pulumi.decodeOptionalInput(
        map['eventsOutOfOrderMaxDelayInSeconds'],
        pulumi.decodeInt,
      ),
      eventsOutOfOrderPolicy: pulumi.decodeOptionalInput(
        map['eventsOutOfOrderPolicy'],
        (value) => value,
      ),
      functions: pulumi.decodeOptionalInput(
        map['functions'],
        (value) => pulumi.decodeObjectList(value, FunctionType.fromMap),
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      inputs: pulumi.decodeOptionalInput(
        map['inputs'],
        (value) => pulumi.decodeObjectList(value, InputType.fromMap),
      ),
      jobName: pulumi.decodeOptionalInput(map['jobName'], pulumi.decodeString),
      jobStorageAccount: pulumi.decodeOptionalObjectInput(
        map['jobStorageAccount'],
        JobStorageAccount.fromMap,
      ),
      jobType: pulumi.decodeOptionalInput(map['jobType'], (value) => value),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      outputErrorPolicy: pulumi.decodeOptionalInput(
        map['outputErrorPolicy'],
        (value) => value,
      ),
      outputStartMode: pulumi.decodeOptionalInput(
        map['outputStartMode'],
        (value) => value,
      ),
      outputStartTime: pulumi.decodeOptionalInput(
        map['outputStartTime'],
        pulumi.decodeString,
      ),
      outputs: pulumi.decodeOptionalInput(
        map['outputs'],
        (value) => pulumi.decodeObjectList(value, OutputType.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transformation: pulumi.decodeOptionalObjectInput(
        map['transformation'],
        Transformation.fromMap,
      ),
    );
  }
}
