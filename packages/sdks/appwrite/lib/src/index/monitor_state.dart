import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Monitor resources.
class const MonitorState({
  /// The request body an http monitor sends, up to 16384 characters. Not accepted for other types.
  final pulumi.Input<String?>? body,

  /// Minimum seconds between two team notifications of the monitor firing, from 300 to 2592000. Alert events fire on every change regardless. Defaults to 3600.
  final pulumi.Input<int?>? cooldown,

  /// The monitor creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The domain a dns monitor queries, such as example.com. Required for dns monitors; not accepted for other types.
  final pulumi.Input<String?>? domain,

  /// Whether the monitor is evaluated. Defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// The ID of an escalation of the organization, such as an appwrite_escalation, that notifies the team step by step until a member acknowledges the alert. When set, notify is not used. Defaults to empty, which notifies the notify roles once.
  final pulumi.Input<String?>? escalationId,

  /// HTTP headers an http monitor sends, as a map of header names and values. Not accepted for other types.
  final pulumi.Input<Map<String, String>?>? headers,

  /// The hostname or IP address a tcp or smtp monitor connects to. Required for tcp and smtp monitors; not accepted for other types.
  final pulumi.Input<String?>? host,

  /// Seconds between two checks of a probe monitor, from 1 to 2592000. Defaults to 60, or to the shortest interval the organization's plan allows when that is longer; left out, an existing monitor keeps its interval. Not accepted for usage monitors.
  final pulumi.Input<int?>? interval,

  /// The HTTP method an http monitor requests the URL with: GET, HEAD, POST, PUT, PATCH, DELETE, OPTIONS. Defaults to GET for http monitors; not accepted for other types.
  final pulumi.Input<String?>? method,

  /// The monitor ID. Generated when not set. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? monitorId,

  /// The monitor name, up to 128 characters.
  final pulumi.Input<String?>? name,

  /// Organization roles, such as owner or developer, whose confirmed members get an email and a console notification when the monitor fires and resolves. An empty list leaves the alert events as the only delivery. Not used while escalationId is set. Defaults to `["owner"]`.
  final pulumi.Input<List<String>?>? notifies,

  /// The port a tcp or smtp monitor connects to, from 1 to 65535. Required for tcp and smtp monitors; not accepted for other types.
  final pulumi.Input<int?>? port,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The record type a dns monitor queries: A, AAAA, CNAME, MX, TXT, NS. Defaults to A for dns monitors; not accepted for other types.
  final pulumi.Input<String?>? record,

  /// The resolver a dns monitor queries, as an IP address with an optional port, such as 1.1.1.1 or [2606:4700:4700::1111]:53. Left out, the server's resolver is used. Not accepted for other types.
  final pulumi.Input<String?>? resolver,

  /// Rules that must all hold for the monitor to fire, each a query string usually written with jsonencode, such as jsonencode({ method = "greaterThan", attribute = "latency", values = [500] }). A usage monitor needs one comparing a usage metric with a threshold, and may add equal rules on resourceType and resourceId to watch one database, bucket, function or site. Probe monitors compare variables of the check: statusCode, latency, certificateDays and certificateLifetime for http; answer, answers and latency for dns; latency for tcp; code, latency, certificateDays and certificateLifetime for smtp. Required for usage monitors. Left out, a probe monitor uses its type's default rules, which are not recorded in state.
  final pulumi.Input<List<String>?>? rules,

  /// How urgent the monitor's alerts are: info, warning, error, critical. Defaults to warning.
  final pulumi.Input<String?>? severity,

  /// Whether the monitor is firing, as of its last evaluation.
  final pulumi.Input<String?>? status,

  /// Seconds a probe monitor's check may take before it fails, from 1 to 60, and no longer than interval. Defaults to 10 for probe monitors; not accepted for usage monitors.
  final pulumi.Input<int?>? timeout,

  /// How an smtp monitor secures the connection: auto (implicit on port 465, starttls on 587 and none otherwise), none, starttls or implicit. Defaults to auto for smtp monitors; not accepted for other types.
  final pulumi.Input<String?>? tlsMode,

  /// What the monitor checks: `http`, `dns`, `tcp` and `smtp` probe a target on their own interval, and `usage` compares a usage metric with a threshold. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? type,

  /// The monitor last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,

  /// The URL an http monitor requests, with an http or https scheme. Required for http monitors; not accepted for other types.
  final pulumi.Input<String?>? url,

  /// Seconds a usage monitor sums a counter metric over, from 60 to 2592000. Gauges compare their latest value. Defaults to 3600 for usage monitors; not accepted for other types.
  final pulumi.Input<int?>? window,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body': ?body,
      'cooldown': ?cooldown,
      'createdAt': ?createdAt,
      'domain': ?domain,
      'enabled': ?enabled,
      'escalationId': ?escalationId,
      'headers': ?headers,
      'host': ?host,
      'interval': ?interval,
      'method': ?method,
      'monitorId': ?monitorId,
      'name': ?name,
      'notifies': ?notifies,
      'port': ?port,
      'projectId': ?projectId,
      'record': ?record,
      'resolver': ?resolver,
      'rules': ?rules,
      'severity': ?severity,
      'status': ?status,
      'timeout': ?timeout,
      'tlsMode': ?tlsMode,
      'type': ?type,
      'updatedAt': ?updatedAt,
      'url': ?url,
      'window': ?window,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeOptionalInput(map['body'], pulumi.decodeString),
      cooldown: pulumi.decodeOptionalInput(map['cooldown'], pulumi.decodeInt),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      escalationId: pulumi.decodeOptionalInput(
        map['escalationId'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      monitorId: pulumi.decodeOptionalInput(
        map['monitorId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notifies: pulumi.decodeOptionalInput(
        map['notifies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      record: pulumi.decodeOptionalInput(map['record'], pulumi.decodeString),
      resolver: pulumi.decodeOptionalInput(
        map['resolver'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      severity: pulumi.decodeOptionalInput(
        map['severity'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
      tlsMode: pulumi.decodeOptionalInput(map['tlsMode'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      window: pulumi.decodeOptionalInput(map['window'], pulumi.decodeInt),
    );
  }
}
