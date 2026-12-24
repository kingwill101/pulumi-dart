// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_info_response.dart';
import 'function_response.dart';
import 'identity_response.dart';
import 'input_response.dart';
import 'job_storage_account_response.dart';
import 'output_response.dart';
import 'sku_response.dart';
import 'transformation_response.dart';

/// Result data returned by getStreamingJob.
class const GetStreamingJobResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The cluster which streaming jobs will run on.
  final ClusterInfoResponse? cluster,

  /// Controls certain runtime behaviors of the streaming job.
  final String? compatibilityLevel,

  /// Valid values are JobStorageAccount and SystemAccount. If set to JobStorageAccount, this requires the user to also specify jobStorageAccount property. .
  final String? contentStoragePolicy,

  /// Value is an ISO-8601 formatted UTC timestamp indicating when the streaming job was created.
  final String? createdDate,

  /// The data locale of the stream analytics job. Value should be the name of a supported .NET Culture from the set https://msdn.microsoft.com/en-us/library/system.globalization.culturetypes(v=vs.110).aspx. Defaults to 'en-US' if none specified.
  final String? dataLocale,

  /// The current entity tag for the streaming job. This is an opaque string. You can use it to detect whether the resource has changed between requests. You can also use it in the If-Match or If-None-Match headers for write operations for optimistic concurrency.
  final String? etag,

  /// The maximum tolerable delay in seconds where events arriving late could be included.  Supported range is -1 to 1814399 (20.23:59:59 days) and -1 is used to specify wait indefinitely. If the property is absent, it is interpreted to have a value of -1.
  final int? eventsLateArrivalMaxDelayInSeconds,

  /// The maximum tolerable delay in seconds where out-of-order events can be adjusted to be back in order.
  final int? eventsOutOfOrderMaxDelayInSeconds,

  /// Indicates the policy to apply to events that arrive out of order in the input event stream.
  final String? eventsOutOfOrderPolicy,

  /// A list of one or more functions for the streaming job. The name property for each function is required when specifying this property in a PUT request. This property cannot be modify via a PATCH operation. You must use the PATCH API available for the individual transformation.
  final List<FunctionResponse>? functions,

  /// Fully qualified resource Id for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Describes the system-assigned managed identity assigned to this job that can be used to authenticate with inputs and outputs.
  final IdentityResponse? identity,

  /// A list of one or more inputs to the streaming job. The name property for each input is required when specifying this property in a PUT request. This property cannot be modify via a PATCH operation. You must use the PATCH API available for the individual input.
  final List<InputResponse>? inputs,

  /// A GUID uniquely identifying the streaming job. This GUID is generated upon creation of the streaming job.
  final String? jobId,

  /// Describes the state of the streaming job.
  final String? jobState,

  /// The properties that are associated with an Azure Storage account with MSI
  final JobStorageAccountResponse? jobStorageAccount,

  /// Describes the type of the job. Valid modes are `Cloud` and 'Edge'.
  final String? jobType,

  /// Value is either an ISO-8601 formatted timestamp indicating the last output event time of the streaming job or null indicating that output has not yet been produced. In case of multiple outputs or multiple streams, this shows the latest value in that set.
  final String? lastOutputEventTime,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Indicates the policy to apply to events that arrive at the output and cannot be written to the external storage due to being malformed (missing column values, column values of wrong type or size).
  final String? outputErrorPolicy,

  /// This property should only be utilized when it is desired that the job be started immediately upon creation. Value may be JobStartTime, CustomTime, or LastOutputEventTime to indicate whether the starting point of the output event stream should start whenever the job is started, start at a custom user time stamp specified via the outputStartTime property, or start from the last event output time.
  final String? outputStartMode,

  /// Value is either an ISO-8601 formatted time stamp that indicates the starting point of the output event stream, or null to indicate that the output event stream will start whenever the streaming job is started. This property must have a value if outputStartMode is set to CustomTime.
  final String? outputStartTime,

  /// A list of one or more outputs for the streaming job. The name property for each output is required when specifying this property in a PUT request. This property cannot be modify via a PATCH operation. You must use the PATCH API available for the individual output.
  final List<OutputResponse>? outputs,

  /// Describes the provisioning status of the streaming job.
  final String? provisioningState,

  /// Describes the SKU of the streaming job. Required on PUT (CreateOrReplace) requests.
  final SkuResponse? sku,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Indicates the query and the number of streaming units to use for the streaming job. The name property of the transformation is required when specifying this property in a PUT request. This property cannot be modify via a PATCH operation. You must use the PATCH API available for the individual transformation.
  final TransformationResponse? transformation,

  /// The type of the resource. Ex- Microsoft.Compute/virtualMachines or Microsoft.Storage/storageAccounts.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'cluster': ?cluster?.toMap(),
      'compatibilityLevel': ?compatibilityLevel,
      'contentStoragePolicy': ?contentStoragePolicy,
      'createdDate': ?createdDate,
      'dataLocale': ?dataLocale,
      'etag': ?etag,
      'eventsLateArrivalMaxDelayInSeconds': ?eventsLateArrivalMaxDelayInSeconds,
      'eventsOutOfOrderMaxDelayInSeconds': ?eventsOutOfOrderMaxDelayInSeconds,
      'eventsOutOfOrderPolicy': ?eventsOutOfOrderPolicy,
      'functions': ?switch (functions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<FunctionResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'identity': ?identity?.toMap(),
      'inputs': ?switch (inputs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<InputResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'jobId': ?jobId,
      'jobState': ?jobState,
      'jobStorageAccount': ?jobStorageAccount?.toMap(),
      'jobType': ?jobType,
      'lastOutputEventTime': ?lastOutputEventTime,
      'location': ?location,
      'name': ?name,
      'outputErrorPolicy': ?outputErrorPolicy,
      'outputStartMode': ?outputStartMode,
      'outputStartTime': ?outputStartTime,
      'outputs': ?switch (outputs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<OutputResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'provisioningState': ?provisioningState,
      'sku': ?sku?.toMap(),
      'tags': ?tags,
      'transformation': ?transformation?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      cluster: pulumi.decodeNullableObject(
        map['cluster'],
        ClusterInfoResponse.fromMap,
      ),
      compatibilityLevel: pulumi.decodeOptional(
        map['compatibilityLevel'],
        pulumi.decodeString,
      ),
      contentStoragePolicy: pulumi.decodeOptional(
        map['contentStoragePolicy'],
        pulumi.decodeString,
      ),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      dataLocale: pulumi.decodeOptional(map['dataLocale'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      eventsLateArrivalMaxDelayInSeconds: pulumi.decodeOptional(
        map['eventsLateArrivalMaxDelayInSeconds'],
        pulumi.decodeInt,
      ),
      eventsOutOfOrderMaxDelayInSeconds: pulumi.decodeOptional(
        map['eventsOutOfOrderMaxDelayInSeconds'],
        pulumi.decodeInt,
      ),
      eventsOutOfOrderPolicy: pulumi.decodeOptional(
        map['eventsOutOfOrderPolicy'],
        pulumi.decodeString,
      ),
      functions: pulumi.decodeOptional(
        map['functions'],
        (value) => pulumi.decodeObjectList(value, FunctionResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      inputs: pulumi.decodeOptional(
        map['inputs'],
        (value) => pulumi.decodeObjectList(value, InputResponse.fromMap),
      ),
      jobId: pulumi.decodeOptional(map['jobId'], pulumi.decodeString),
      jobState: pulumi.decodeOptional(map['jobState'], pulumi.decodeString),
      jobStorageAccount: pulumi.decodeNullableObject(
        map['jobStorageAccount'],
        JobStorageAccountResponse.fromMap,
      ),
      jobType: pulumi.decodeOptional(map['jobType'], pulumi.decodeString),
      lastOutputEventTime: pulumi.decodeOptional(
        map['lastOutputEventTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outputErrorPolicy: pulumi.decodeOptional(
        map['outputErrorPolicy'],
        pulumi.decodeString,
      ),
      outputStartMode: pulumi.decodeOptional(
        map['outputStartMode'],
        pulumi.decodeString,
      ),
      outputStartTime: pulumi.decodeOptional(
        map['outputStartTime'],
        pulumi.decodeString,
      ),
      outputs: pulumi.decodeOptional(
        map['outputs'],
        (value) => pulumi.decodeObjectList(value, OutputResponse.fromMap),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transformation: pulumi.decodeNullableObject(
        map['transformation'],
        TransformationResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
