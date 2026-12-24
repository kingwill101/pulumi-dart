// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logpush_job_output_options.dart';

/// Input properties used for looking up and filtering LogpushJob resources.
class const LogpushJobState({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// Name of the dataset. A list of supported datasets can be found on the [Developer Docs](https://developers.cloudflare.com/logs/reference/log-fields/).
  /// Available values: "access*requests", "account*abuse*protection*events", "ai*gateway*events", "audit*logs", "audit*logs*v2", "biso*user*actions", "casb*findings", "device*posture*results", "dex*application*tests", "dex*device*state*events", "dlp*forensic*copies", "dns*firewall*logs", "dns*logs", "email*security*alerts", "email*security*post*delivery*events", "firewall*events", "gateway*dns", "gateway*http", "gateway*network", "http*requests", "ipsec*logs", "magic*bgp*logs", "magic*ids*detections", "mcp*portal*logs", "mnm*flow*logs", "nel*reports", "network*analytics*logs", "page*shield*events", "sinkhole*http*logs", "spectrum*events", "ssh*logs", "turnstile*events", "warp*config*changes", "warp*toggle*changes", "websocket*analytics", "workers*trace*events", "zaraz*events", "zero*trust*network_sessions".
  final pulumi.Input<String?>? dataset,

  /// Uniquely identifies a resource (such as an s3 bucket) where data. will be pushed. Additional configuration parameters supported by the destination may be included.
  final pulumi.Input<String?>? destinationConf,

  /// Sanitized destination descriptor with credentials removed.
  final pulumi.Input<String?>? destinationName,

  /// Flag that indicates if the job is enabled.
  final pulumi.Input<bool?>? enabled,

  /// If not null, the job is currently failing. Failures are usually. repetitive (example: no permissions to write to destination bucket). Only the last failure is recorded. On successful execution of a job the error*message and last*error are set to null.
  final pulumi.Input<String?>? errorMessage,

  /// The filters to select the events to include and/or remove from your logs. For more information, refer to [Filters](https://developers.cloudflare.com/logs/reference/filters/).
  final pulumi.Input<String?>? filter,

  /// When true, excludes DDoS attack traffic from logs. This option is supported for the `httpRequests`, `firewallEvents`, and `networkAnalyticsLogs` datasets.
  final pulumi.Input<bool?>? filterAttackTraffic,

  /// This field is deprecated. Please use `max_upload_*` parameters instead. . The frequency at which Cloudflare sends batches of logs to your destination. Setting frequency to high sends your logs in larger quantities of smaller files. Setting frequency to low sends logs in smaller quantities of larger files.
  /// Available values: "high", "low".
  final pulumi.Input<String?>? frequency,

  /// The kind parameter (optional) is used to differentiate between Logpush and Edge Log Delivery jobs (when supported by the dataset).
  /// Available values: "", "edge".
  final pulumi.Input<String?>? kind,

  /// Records the last time for which logs have been successfully pushed. If the last successful push was for logs range 2018-07-23T10:00:00Z to 2018-07-23T10:01:00Z then the value of this field will be 2018-07-23T10:01:00Z. If the job has never run or has just been enabled and hasn't run yet then the field will be empty.
  final pulumi.Input<String?>? lastComplete,

  /// Records the last time the job failed. If not null, the job is currently. failing. If null, the job has either never failed or has run successfully at least once since last failure. See also the errorMessage field.
  final pulumi.Input<String?>? lastError,

  /// This field is deprecated. Use `outputOptions` instead. Configuration string. It specifies things like requested fields and timestamp formats. If migrating from the logpull api, copy the url (full url or just the query string) of your call here, and logpush will keep on making this call for you, setting start and end times appropriately.
  final pulumi.Input<String?>? logpullOptions,

  /// The maximum uncompressed file size of a batch of logs. This setting value must be between `5 MB` and `1 GB`, or `0` to disable it. Note that you cannot set a minimum file size; this means that log files may be much smaller than this batch size.
  final pulumi.Input<int?>? maxUploadBytes,

  /// The maximum interval in seconds for log batches. This setting must be between 30 and 300 seconds (5 minutes), or `0` to disable it. Note that you cannot specify a minimum interval for log batches; this means that log files may be sent in shorter intervals than this.
  final pulumi.Input<int?>? maxUploadIntervalSeconds,

  /// The maximum number of log lines per batch. This setting must be between 1000 and 1,000,000 lines, or `0` to disable it. Note that you cannot specify a minimum number of log lines per batch; this means that log files may contain many fewer lines than this.
  final pulumi.Input<int?>? maxUploadRecords,

  /// Optional human readable job name. Not unique. Cloudflare suggests. that you set this to a meaningful string, like the domain name, to make it easier to identify your job.
  final pulumi.Input<String?>? name,

  /// The structured replacement for `logpullOptions`. When including this field, the `logpullOption` field will be ignored.
  final pulumi.Input<LogpushJobOutputOptions?>? outputOptions,

  /// Ownership challenge token to prove destination ownership.
  final pulumi.Input<String?>? ownershipChallenge,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'dataset': ?dataset,
      'destinationConf': ?destinationConf,
      'destinationName': ?destinationName,
      'enabled': ?enabled,
      'errorMessage': ?errorMessage,
      'filter': ?filter,
      'filterAttackTraffic': ?filterAttackTraffic,
      'frequency': ?frequency,
      'kind': ?kind,
      'lastComplete': ?lastComplete,
      'lastError': ?lastError,
      'logpullOptions': ?logpullOptions,
      'maxUploadBytes': ?maxUploadBytes,
      'maxUploadIntervalSeconds': ?maxUploadIntervalSeconds,
      'maxUploadRecords': ?maxUploadRecords,
      'name': ?name,
      'outputOptions':
          ?pulumi.Input.mapOptionalInputValue<
            LogpushJobOutputOptions,
            Map<String, dynamic>
          >(outputOptions, (value) => value.toMap()),
      'ownershipChallenge': ?ownershipChallenge,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      dataset: pulumi.decodeOptionalInput(map['dataset'], pulumi.decodeString),
      destinationConf: pulumi.decodeOptionalInput(
        map['destinationConf'],
        pulumi.decodeString,
      ),
      destinationName: pulumi.decodeOptionalInput(
        map['destinationName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      filterAttackTraffic: pulumi.decodeOptionalInput(
        map['filterAttackTraffic'],
        pulumi.decodeBool,
      ),
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      lastComplete: pulumi.decodeOptionalInput(
        map['lastComplete'],
        pulumi.decodeString,
      ),
      lastError: pulumi.decodeOptionalInput(
        map['lastError'],
        pulumi.decodeString,
      ),
      logpullOptions: pulumi.decodeOptionalInput(
        map['logpullOptions'],
        pulumi.decodeString,
      ),
      maxUploadBytes: pulumi.decodeOptionalInput(
        map['maxUploadBytes'],
        pulumi.decodeInt,
      ),
      maxUploadIntervalSeconds: pulumi.decodeOptionalInput(
        map['maxUploadIntervalSeconds'],
        pulumi.decodeInt,
      ),
      maxUploadRecords: pulumi.decodeOptionalInput(
        map['maxUploadRecords'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outputOptions: pulumi.decodeOptionalObjectInput(
        map['outputOptions'],
        LogpushJobOutputOptions.fromMap,
      ),
      ownershipChallenge: pulumi.decodeOptionalInput(
        map['ownershipChallenge'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
