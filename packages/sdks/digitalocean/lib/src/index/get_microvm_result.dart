// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_microvm_auto_pause.dart';
import 'get_microvm_egress_policy.dart';
import 'get_microvm_size.dart';
import 'get_microvm_source.dart';
import 'get_microvm_url.dart';

/// Result data returned by getMicrovm.
class const GetMicrovmResult({
  /// Auto-pause configuration:
  final List<GetMicrovmAutoPause>? autoPauses,

  /// Whether the MicroVM resumes automatically on incoming HTTP traffic.
  final bool? autoResume,

  /// The date and time the MicroVM was created.
  final String? createdAt,

  /// The observed lifecycle state of the MicroVM, such as `running` or `paused`.
  final String? currentState,

  /// The outbound allow list set at create. Empty when egress is unrestricted:
  final List<GetMicrovmEgressPolicy>? egressPolicies,
  final Map<String, String>? environment,

  /// A description of the failure when `currentState` is `failed`.
  final String? failureReason,
  final int? httpPort,

  /// The HTTP protocol the workload serves: `http` or `http2`.
  final String? httpProtocol,

  /// The ID of the MicroVM.
  final String? id,
  final bool? ingressEnabled,

  /// The name of the MicroVM.
  final String? name,

  /// The networking mode: `public` or `vpc`.
  final String? networking,

  /// The guest ports open for ingress.
  final List<int>? ports,

  /// Whether the workload runs under the privileged profile.
  final bool? privileged,

  /// The slug of the region the MicroVM is in.
  final String? region,

  /// The compute size of the MicroVM:
  final List<GetMicrovmSize>? sizes,

  /// What the MicroVM runs:
  final List<GetMicrovmSource>? sources,
  final String? state,

  /// The tags applied to the MicroVM.
  final List<String>? tags,

  /// A list of ingress URLs for the MicroVM:
  final List<GetMicrovmUrl>? urls,

  /// The uniform resource name (URN) for the MicroVM.
  final String? urn,
  final String? vpcUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoPauses': ?switch (autoPauses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetMicrovmAutoPause, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'autoResume': ?autoResume,
      'createdAt': ?createdAt,
      'currentState': ?currentState,
      'egressPolicies': ?switch (egressPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetMicrovmEgressPolicy, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'environment': ?environment,
      'failureReason': ?failureReason,
      'httpPort': ?httpPort,
      'httpProtocol': ?httpProtocol,
      'id': ?id,
      'ingressEnabled': ?ingressEnabled,
      'name': ?name,
      'networking': ?networking,
      'ports': ?ports,
      'privileged': ?privileged,
      'region': ?region,
      'sizes': ?switch (sizes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetMicrovmSize, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'sources': ?switch (sources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetMicrovmSource, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'state': ?state,
      'tags': ?tags,
      'urls': ?switch (urls) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetMicrovmUrl, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'urn': ?urn,
      'vpcUuid': ?vpcUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoPauses: pulumi.decodeOptional(
        map['autoPauses'],
        (value) => pulumi.decodeObjectList(value, GetMicrovmAutoPause.fromMap),
      ),
      autoResume: pulumi.decodeOptional(map['autoResume'], pulumi.decodeBool),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      currentState: pulumi.decodeOptional(
        map['currentState'],
        pulumi.decodeString,
      ),
      egressPolicies: pulumi.decodeOptional(
        map['egressPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, GetMicrovmEgressPolicy.fromMap),
      ),
      environment: pulumi.decodeOptional(
        map['environment'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      failureReason: pulumi.decodeOptional(
        map['failureReason'],
        pulumi.decodeString,
      ),
      httpPort: pulumi.decodeOptional(map['httpPort'], pulumi.decodeInt),
      httpProtocol: pulumi.decodeOptional(
        map['httpProtocol'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ingressEnabled: pulumi.decodeOptional(
        map['ingressEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networking: pulumi.decodeOptional(map['networking'], pulumi.decodeString),
      ports: pulumi.decodeOptional(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      privileged: pulumi.decodeOptional(map['privileged'], pulumi.decodeBool),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      sizes: pulumi.decodeOptional(
        map['sizes'],
        (value) => pulumi.decodeObjectList(value, GetMicrovmSize.fromMap),
      ),
      sources: pulumi.decodeOptional(
        map['sources'],
        (value) => pulumi.decodeObjectList(value, GetMicrovmSource.fromMap),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      urls: pulumi.decodeOptional(
        map['urls'],
        (value) => pulumi.decodeObjectList(value, GetMicrovmUrl.fromMap),
      ),
      urn: pulumi.decodeOptional(map['urn'], pulumi.decodeString),
      vpcUuid: pulumi.decodeOptional(map['vpcUuid'], pulumi.decodeString),
    );
  }
}
