// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_logpush_dataset_job_output_options.dart';

/// Result data returned by getLogpushDatasetJob.
class const GetLogpushDatasetJobResult({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final String? accountId,

  /// Name of the dataset. A list of supported datasets can be found on the [Developer Docs](https://developers.cloudflare.com/logs/reference/log-fields/).
  /// Available values: "access*requests", "account*abuse*protection*events", "ai*gateway*events", "audit*logs", "audit*logs*v2", "biso*user*actions", "casb*findings", "device*posture*results", "dex*application*tests", "dex*device*state*events", "dlp*forensic*copies", "dns*firewall*logs", "dns*logs", "email*security*alerts", "email*security*post*delivery*events", "firewall*events", "gateway*dns", "gateway*http", "gateway*network", "http*requests", "ipsec*logs", "magic*bgp*logs", "magic*ids*detections", "mcp*portal*logs", "mnm*flow*logs", "nel*reports", "network*analytics*logs", "page*shield*events", "sinkhole*http*logs", "spectrum*events", "ssh*logs", "turnstile*events", "warp*config*changes", "warp*toggle*changes", "websocket*analytics", "workers*trace*events", "zaraz*events", "zero*trust*network_sessions".
  final String? dataset,

  /// Name of the dataset. A list of supported datasets can be found on the [Developer Docs](https://developers.cloudflare.com/logs/reference/log-fields/).
  /// Available values: "access*requests", "account*abuse*protection*events", "ai*gateway*events", "audit*logs", "audit*logs*v2", "biso*user*actions", "casb*findings", "device*posture*results", "dex*application*tests", "dex*device*state*events", "dlp*forensic*copies", "dns*firewall*logs", "dns*logs", "email*security*alerts", "email*security*post*delivery*events", "firewall*events", "gateway*dns", "gateway*http", "gateway*network", "http*requests", "ipsec*logs", "magic*bgp*logs", "magic*ids*detections", "mcp*portal*logs", "mnm*flow*logs", "nel*reports", "network*analytics*logs", "page*shield*events", "sinkhole*http*logs", "spectrum*events", "ssh*logs", "turnstile*events", "warp*config*changes", "warp*toggle*changes", "websocket*analytics", "workers*trace*events", "zaraz*events", "zero*trust*network_sessions".
  final String? datasetId,

  /// Uniquely identifies a resource (such as an s3 bucket) where data. will be pushed. Additional configuration parameters supported by the destination may be included.
  final String? destinationConf,

  /// Sanitized destination descriptor with credentials removed.
  final String? destinationName,

  /// Flag that indicates if the job is enabled.
  final bool? enabled,

  /// If not null, the job is currently failing. Failures are usually. repetitive (example: no permissions to write to destination bucket). Only the last failure is recorded. On successful execution of a job the error*message and last*error are set to null.
  final String? errorMessage,

  /// When true, excludes DDoS attack traffic from logs. This option is supported for the `httpRequests`, `firewallEvents`, and `networkAnalyticsLogs` datasets.
  final bool? filterAttackTraffic,

  /// This field is deprecated. Please use `max_upload_*` parameters instead. . The frequency at which Cloudflare sends batches of logs to your destination. Setting frequency to high sends your logs in larger quantities of smaller files. Setting frequency to low sends logs in smaller quantities of larger files.
  /// Available values: "high", "low".
  final String? frequency,

  /// Unique id of the job.
  final int? id,

  /// The kind parameter (optional) is used to differentiate between Logpush and Edge Log Delivery jobs (when supported by the dataset).
  /// Available values: "", "edge".
  final String? kind,

  /// Records the last time for which logs have been successfully pushed. If the last successful push was for logs range 2018-07-23T10:00:00Z to 2018-07-23T10:01:00Z then the value of this field will be 2018-07-23T10:01:00Z. If the job has never run or has just been enabled and hasn't run yet then the field will be empty.
  final String? lastComplete,

  /// Records the last time the job failed. If not null, the job is currently. failing. If null, the job has either never failed or has run successfully at least once since last failure. See also the errorMessage field.
  final String? lastError,

  /// This field is deprecated. Use `outputOptions` instead. Configuration string. It specifies things like requested fields and timestamp formats. If migrating from the logpull api, copy the url (full url or just the query string) of your call here, and logpush will keep on making this call for you, setting start and end times appropriately.
  final String? logpullOptions,

  /// The maximum uncompressed file size of a batch of logs. This setting value must be between `5 MB` and `1 GB`, or `0` to disable it. Note that you cannot set a minimum file size; this means that log files may be much smaller than this batch size.
  final int? maxUploadBytes,

  /// The maximum interval in seconds for log batches. This setting must be between 30 and 300 seconds (5 minutes), or `0` to disable it. Note that you cannot specify a minimum interval for log batches; this means that log files may be sent in shorter intervals than this.
  final int? maxUploadIntervalSeconds,

  /// The maximum number of log lines per batch. This setting must be between 1000 and 1,000,000 lines, or `0` to disable it. Note that you cannot specify a minimum number of log lines per batch; this means that log files may contain many fewer lines than this.
  final int? maxUploadRecords,

  /// Optional human readable job name. Not unique. Cloudflare suggests. that you set this to a meaningful string, like the domain name, to make it easier to identify your job.
  final String? name,

  /// The structured replacement for `logpullOptions`. When including this field, the `logpullOption` field will be ignored.
  final GetLogpushDatasetJobOutputOptions? outputOptions,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'dataset': ?dataset,
      'datasetId': ?datasetId,
      'destinationConf': ?destinationConf,
      'destinationName': ?destinationName,
      'enabled': ?enabled,
      'errorMessage': ?errorMessage,
      'filterAttackTraffic': ?filterAttackTraffic,
      'frequency': ?frequency,
      'id': ?id,
      'kind': ?kind,
      'lastComplete': ?lastComplete,
      'lastError': ?lastError,
      'logpullOptions': ?logpullOptions,
      'maxUploadBytes': ?maxUploadBytes,
      'maxUploadIntervalSeconds': ?maxUploadIntervalSeconds,
      'maxUploadRecords': ?maxUploadRecords,
      'name': ?name,
      'outputOptions': ?outputOptions?.toMap(),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      dataset: pulumi.decodeOptional(map['dataset'], pulumi.decodeString),
      datasetId: pulumi.decodeOptional(map['datasetId'], pulumi.decodeString),
      destinationConf: pulumi.decodeOptional(
        map['destinationConf'],
        pulumi.decodeString,
      ),
      destinationName: pulumi.decodeOptional(
        map['destinationName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      errorMessage: pulumi.decodeOptional(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      filterAttackTraffic: pulumi.decodeOptional(
        map['filterAttackTraffic'],
        pulumi.decodeBool,
      ),
      frequency: pulumi.decodeOptional(map['frequency'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      lastComplete: pulumi.decodeOptional(
        map['lastComplete'],
        pulumi.decodeString,
      ),
      lastError: pulumi.decodeOptional(map['lastError'], pulumi.decodeString),
      logpullOptions: pulumi.decodeOptional(
        map['logpullOptions'],
        pulumi.decodeString,
      ),
      maxUploadBytes: pulumi.decodeOptional(
        map['maxUploadBytes'],
        pulumi.decodeInt,
      ),
      maxUploadIntervalSeconds: pulumi.decodeOptional(
        map['maxUploadIntervalSeconds'],
        pulumi.decodeInt,
      ),
      maxUploadRecords: pulumi.decodeOptional(
        map['maxUploadRecords'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outputOptions: pulumi.decodeNullableObject(
        map['outputOptions'],
        GetLogpushDatasetJobOutputOptions.fromMap,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
