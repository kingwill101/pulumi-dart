import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitor_args.dart';
import 'monitor_state.dart';

class Monitor extends pulumi.CustomResource {
  /// The request body an http monitor sends, up to 16384 characters. Not accepted for other types.
  late final pulumi.Output<String?> body;

  /// Minimum seconds between two team notifications of the monitor firing, from 300 to 2592000. Alert events fire on every change regardless. Defaults to 3600.
  late final pulumi.Output<int> cooldown;

  /// The monitor creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The domain a dns monitor queries, such as example.com. Required for dns monitors; not accepted for other types.
  late final pulumi.Output<String?> domain;

  /// Whether the monitor is evaluated. Defaults to true.
  late final pulumi.Output<bool> enabled;

  /// The ID of an escalation of the organization, such as an appwrite_escalation, that notifies the team step by step until a member acknowledges the alert. When set, notify is not used. Defaults to empty, which notifies the notify roles once.
  late final pulumi.Output<String> escalationId;

  /// HTTP headers an http monitor sends, as a map of header names and values. Not accepted for other types.
  late final pulumi.Output<Map<String, String>?> headers;

  /// The hostname or IP address a tcp or smtp monitor connects to. Required for tcp and smtp monitors; not accepted for other types.
  late final pulumi.Output<String?> host;

  /// Seconds between two checks of a probe monitor, from 1 to 2592000. Defaults to 60, or to the shortest interval the organization's plan allows when that is longer; left out, an existing monitor keeps its interval. Not accepted for usage monitors.
  late final pulumi.Output<int> interval;

  /// The HTTP method an http monitor requests the URL with: GET, HEAD, POST, PUT, PATCH, DELETE, OPTIONS. Defaults to GET for http monitors; not accepted for other types.
  late final pulumi.Output<String> method;

  /// The monitor ID. Generated when not set. Changing this forces a new resource to be created.
  late final pulumi.Output<String> monitorId;

  /// The monitor name, up to 128 characters.
  late final pulumi.Output<String> name;

  /// Organization roles, such as owner or developer, whose confirmed members get an email and a console notification when the monitor fires and resolves. An empty list leaves the alert events as the only delivery. Not used while escalationId is set. Defaults to `["owner"]`.
  late final pulumi.Output<List<String>> notifies;

  /// The port a tcp or smtp monitor connects to, from 1 to 65535. Required for tcp and smtp monitors; not accepted for other types.
  late final pulumi.Output<int?> port;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The record type a dns monitor queries: A, AAAA, CNAME, MX, TXT, NS. Defaults to A for dns monitors; not accepted for other types.
  late final pulumi.Output<String> record;

  /// The resolver a dns monitor queries, as an IP address with an optional port, such as 1.1.1.1 or [2606:4700:4700::1111]:53. Left out, the server's resolver is used. Not accepted for other types.
  late final pulumi.Output<String?> resolver;

  /// Rules that must all hold for the monitor to fire, each a query string usually written with jsonencode, such as jsonencode({ method = "greaterThan", attribute = "latency", values = [500] }). A usage monitor needs one comparing a usage metric with a threshold, and may add equal rules on resourceType and resourceId to watch one database, bucket, function or site. Probe monitors compare variables of the check: statusCode, latency, certificateDays and certificateLifetime for http; answer, answers and latency for dns; latency for tcp; code, latency, certificateDays and certificateLifetime for smtp. Required for usage monitors. Left out, a probe monitor uses its type's default rules, which are not recorded in state.
  late final pulumi.Output<List<String>?> rules;

  /// How urgent the monitor's alerts are: info, warning, error, critical. Defaults to warning.
  late final pulumi.Output<String> severity;

  /// Whether the monitor is firing, as of its last evaluation.
  late final pulumi.Output<String> status;

  /// Seconds a probe monitor's check may take before it fails, from 1 to 60, and no longer than interval. Defaults to 10 for probe monitors; not accepted for usage monitors.
  late final pulumi.Output<int> timeout;

  /// How an smtp monitor secures the connection: auto (implicit on port 465, starttls on 587 and none otherwise), none, starttls or implicit. Defaults to auto for smtp monitors; not accepted for other types.
  late final pulumi.Output<String> tlsMode;

  /// What the monitor checks: `http`, `dns`, `tcp` and `smtp` probe a target on their own interval, and `usage` compares a usage metric with a threshold. Changing this forces a new resource to be created.
  late final pulumi.Output<String> type;

  /// The monitor last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// The URL an http monitor requests, with an http or https scheme. Required for http monitors; not accepted for other types.
  late final pulumi.Output<String?> url;

  /// Seconds a usage monitor sums a counter metric over, from 60 to 2592000. Gauges compare their latest value. Defaults to 3600 for usage monitors; not accepted for other types.
  late final pulumi.Output<int> window;

  /// Creates a new [Monitor].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Monitor]. {@macro pulumi_index_monitor_monitor_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Monitor(
    String name, {
    MonitorArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/monitor:Monitor',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.1',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
         additionalSecretOutputs: const ['headers'],
       ) {
    body = registerOutput<String?>('body');
    cooldown = registerOutput<int>('cooldown');
    createdAt = registerOutput<String>('createdAt');
    domain = registerOutput<String?>('domain');
    enabled = registerOutput<bool>('enabled');
    escalationId = registerOutput<String>('escalationId');
    headers = registerOutput<Map<String, String>?>(
      'headers',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    host = registerOutput<String?>('host');
    interval = registerOutput<int>('interval');
    method = registerOutput<String>('method');
    monitorId = registerOutput<String>('monitorId');
    this.name = registerOutput<String>('name');
    notifies = registerOutput<List<String>>(
      'notifies',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    port = registerOutput<int?>('port');
    projectId = registerOutput<String>('projectId');
    record = registerOutput<String>('record');
    resolver = registerOutput<String?>('resolver');
    rules = registerOutput<List<String>?>(
      'rules',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    severity = registerOutput<String>('severity');
    status = registerOutput<String>('status');
    timeout = registerOutput<int>('timeout');
    tlsMode = registerOutput<String>('tlsMode');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
    url = registerOutput<String?>('url');
    window = registerOutput<int>('window');
  }

  /// Gets an existing [Monitor] resource's state with the given [name] and [id].
  static Monitor get(
    String name,
    pulumi.Input<String> id, {
    MonitorState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Monitor._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Monitor._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/monitor:Monitor',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    body = registerOutput<String?>('body');
    cooldown = registerOutput<int>('cooldown');
    createdAt = registerOutput<String>('createdAt');
    domain = registerOutput<String?>('domain');
    enabled = registerOutput<bool>('enabled');
    escalationId = registerOutput<String>('escalationId');
    headers = registerOutput<Map<String, String>?>(
      'headers',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    host = registerOutput<String?>('host');
    interval = registerOutput<int>('interval');
    method = registerOutput<String>('method');
    monitorId = registerOutput<String>('monitorId');
    this.name = registerOutput<String>('name');
    notifies = registerOutput<List<String>>(
      'notifies',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    port = registerOutput<int?>('port');
    projectId = registerOutput<String>('projectId');
    record = registerOutput<String>('record');
    resolver = registerOutput<String?>('resolver');
    rules = registerOutput<List<String>?>(
      'rules',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    severity = registerOutput<String>('severity');
    status = registerOutput<String>('status');
    timeout = registerOutput<int>('timeout');
    tlsMode = registerOutput<String>('tlsMode');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
    url = registerOutput<String?>('url');
    window = registerOutput<int>('window');
  }

  /// Creates a typed reference to an existing [Monitor] resource.
  Monitor.reference(String urn)
    : super(
        'appwrite:index/monitor:Monitor',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['headers'],
        isResourceReference: true,
      ) {
    body = registerOutput<String?>('body');
    cooldown = registerOutput<int>('cooldown');
    createdAt = registerOutput<String>('createdAt');
    domain = registerOutput<String?>('domain');
    enabled = registerOutput<bool>('enabled');
    escalationId = registerOutput<String>('escalationId');
    headers = registerOutput<Map<String, String>?>(
      'headers',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    host = registerOutput<String?>('host');
    interval = registerOutput<int>('interval');
    method = registerOutput<String>('method');
    monitorId = registerOutput<String>('monitorId');
    name = registerOutput<String>('name');
    notifies = registerOutput<List<String>>(
      'notifies',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    port = registerOutput<int?>('port');
    projectId = registerOutput<String>('projectId');
    record = registerOutput<String>('record');
    resolver = registerOutput<String?>('resolver');
    rules = registerOutput<List<String>?>(
      'rules',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    severity = registerOutput<String>('severity');
    status = registerOutput<String>('status');
    timeout = registerOutput<int>('timeout');
    tlsMode = registerOutput<String>('tlsMode');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
    url = registerOutput<String?>('url');
    window = registerOutput<int>('window');
  }
}
