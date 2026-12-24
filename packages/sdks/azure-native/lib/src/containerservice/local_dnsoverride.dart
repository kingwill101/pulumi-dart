// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Overrides for localDNS profile.
class LocalDNSOverride {
  /// Cache max TTL in seconds. See [cache plugin](https://coredns.io/plugins/cache) for more information.
  final pulumi.Input<int?>? cacheDurationInSeconds;

  /// Destination server for DNS queries to be forwarded from localDNS.
  final pulumi.Input<dynamic>? forwardDestination;

  /// Forward policy for selecting upstream DNS server. See [forward plugin](https://coredns.io/plugins/forward) for more information.
  final pulumi.Input<dynamic>? forwardPolicy;

  /// Maximum number of concurrent queries. See [forward plugin](https://coredns.io/plugins/forward) for more information.
  final pulumi.Input<int?>? maxConcurrent;

  /// Enforce TCP or prefer UDP protocol for connections from localDNS to upstream DNS server.
  final pulumi.Input<dynamic>? protocol;

  /// Log level for DNS queries in localDNS.
  final pulumi.Input<dynamic>? queryLogging;

  /// Policy for serving stale data. See [cache plugin](https://coredns.io/plugins/cache) for more information.
  final pulumi.Input<dynamic>? serveStale;

  /// Serve stale duration in seconds. See [cache plugin](https://coredns.io/plugins/cache) for more information.
  final pulumi.Input<int?>? serveStaleDurationInSeconds;

  /// Creates a new [LocalDNSOverride].
  /// [cacheDurationInSeconds] Cache max TTL in seconds. See [cache plugin](https://coredns.io/plugins/cache) for more information.
  /// [forwardDestination] Destination server for DNS queries to be forwarded from localDNS.
  /// [forwardPolicy] Forward policy for selecting upstream DNS server. See [forward plugin](https://coredns.io/plugins/forward) for more information.
  /// [maxConcurrent] Maximum number of concurrent queries. See [forward plugin](https://coredns.io/plugins/forward) for more information.
  /// [protocol] Enforce TCP or prefer UDP protocol for connections from localDNS to upstream DNS server.
  /// [queryLogging] Log level for DNS queries in localDNS.
  /// [serveStale] Policy for serving stale data. See [cache plugin](https://coredns.io/plugins/cache) for more information.
  /// [serveStaleDurationInSeconds] Serve stale duration in seconds. See [cache plugin](https://coredns.io/plugins/cache) for more information.
  new({
    pulumi.Input<int?>? cacheDurationInSeconds,
    pulumi.Input<dynamic>? forwardDestination,
    pulumi.Input<dynamic>? forwardPolicy,
    pulumi.Input<int?>? maxConcurrent,
    pulumi.Input<dynamic>? protocol,
    pulumi.Input<dynamic>? queryLogging,
    pulumi.Input<dynamic>? serveStale,
    pulumi.Input<int?>? serveStaleDurationInSeconds,
  }) : cacheDurationInSeconds =
           cacheDurationInSeconds ?? pulumi.Input.fromValue(3600),
       forwardDestination =
           forwardDestination ?? pulumi.Input.fromValue('ClusterCoreDNS'),
       forwardPolicy = forwardPolicy ?? pulumi.Input.fromValue('Sequential'),
       maxConcurrent = maxConcurrent ?? pulumi.Input.fromValue(1000),
       protocol = protocol ?? pulumi.Input.fromValue('PreferUDP'),
       queryLogging = queryLogging ?? pulumi.Input.fromValue('Error'),
       serveStale = serveStale ?? pulumi.Input.fromValue('Immediate'),
       serveStaleDurationInSeconds =
           serveStaleDurationInSeconds ?? pulumi.Input.fromValue(3600);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheDurationInSeconds': ?cacheDurationInSeconds,
      'forwardDestination': ?forwardDestination,
      'forwardPolicy': ?forwardPolicy,
      'maxConcurrent': ?maxConcurrent,
      'protocol': ?protocol,
      'queryLogging': ?queryLogging,
      'serveStale': ?serveStale,
      'serveStaleDurationInSeconds': ?serveStaleDurationInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheDurationInSeconds: pulumi.decodeOptionalInput(
        map['cacheDurationInSeconds'],
        pulumi.decodeInt,
      ),
      forwardDestination: pulumi.decodeOptionalInput(
        map['forwardDestination'],
        (value) => value,
      ),
      forwardPolicy: pulumi.decodeOptionalInput(
        map['forwardPolicy'],
        (value) => value,
      ),
      maxConcurrent: pulumi.decodeOptionalInput(
        map['maxConcurrent'],
        pulumi.decodeInt,
      ),
      protocol: pulumi.decodeOptionalInput(map['protocol'], (value) => value),
      queryLogging: pulumi.decodeOptionalInput(
        map['queryLogging'],
        (value) => value,
      ),
      serveStale: pulumi.decodeOptionalInput(
        map['serveStale'],
        (value) => value,
      ),
      serveStaleDurationInSeconds: pulumi.decodeOptionalInput(
        map['serveStaleDurationInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
