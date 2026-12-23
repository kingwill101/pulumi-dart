// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'microvm_auto_pause.dart';
import 'microvm_egress_policy.dart';
import 'microvm_size.dart';
import 'microvm_source.dart';
import 'microvm_url.dart';

/// Input properties used for looking up and filtering Microvm resources.
class MicrovmState {
  /// Auto-pause configuration. When omitted, the product default (enabled) applies.
  final pulumi.Input<MicrovmAutoPause?>? autoPause;
  /// Whether the MicroVM resumes automatically on incoming HTTP traffic. When omitted, the product default (enabled) applies.
  final pulumi.Input<bool?>? autoResume;
  /// The date and time the MicroVM was created.
  final pulumi.Input<String?>? createdAt;
  /// The observed lifecycle state of the MicroVM, such as `running` or `paused`.
  final pulumi.Input<String?>? currentState;
  /// The uniform resource name (URN) for the MicroVM.
  final pulumi.Input<String?>? digitaloceanUrn;
  /// An outbound allow list. When omitted, egress is unrestricted; a MicroVM restored from a checkpoint inherits its origin's policy. Only valid with public networking, and a change forces a new MicroVM.
  final pulumi.Input<MicrovmEgressPolicy?>? egressPolicy;
  /// A map of environment variables to pass to the workload.
  final pulumi.Input<Map<String, String>?>? environment;
  /// A description of the failure when `currentState` is `failed`.
  final pulumi.Input<String?>? failureReason;
  /// The port the workload serves HTTP on.
  final pulumi.Input<int?>? httpPort;
  /// The HTTP protocol the workload serves: `http` or `http2`.
  final pulumi.Input<String?>? httpProtocol;
  /// Whether the MicroVM is created with a default public ingress URL. Defaults to `true`. Set to `false` to create the MicroVM without a default URL; additional URLs can be added later with the `digitalocean.MicrovmIngress` resource. This is a create-time option, so a change forces a new MicroVM.
  final pulumi.Input<bool?>? ingressEnabled;
  /// The name of the MicroVM. A change renames the MicroVM in place.
  final pulumi.Input<String?>? name;
  /// The networking mode: `public` or `vpc`.
  final pulumi.Input<String?>? networking;
  /// A list of guest ports to open for ingress. Defaults to `httpPort` only.
  final pulumi.Input<List<int>?>? ports;
  /// Whether the workload runs under the privileged profile, which an image that runs its own container engine (Docker) needs. When omitted, your team's default applies: privileged when Docker workloads are enabled for the team. Set to `false` to create an unprivileged MicroVM on such a team. Only valid with `source.oci_ref`. This is a create-time option, so a change forces a new MicroVM.
  final pulumi.Input<bool?>? privileged;
  /// The slug of the region to create the MicroVM in. Required when creating from `source.oci_ref`; inherited from the checkpoint when omitted on a restore.
  final pulumi.Input<String?>? region;
  /// The compute size of the MicroVM. Required when creating from `source.oci_ref`; inherited from the checkpoint when omitted on a restore.
  final pulumi.Input<MicrovmSize?>? size;
  /// What the MicroVM runs. Exactly one of the following must be set:
  final pulumi.Input<MicrovmSource?>? source;
  /// The desired lifecycle state: `running` or `paused`. Defaults to `running`. When `autoPause` is enabled, a MicroVM that the platform has paused is not resumed to match `running`.
  final pulumi.Input<String?>? state;
  /// A list of tag names to apply to the MicroVM. A change replaces the tag set in place.
  final pulumi.Input<List<String>?>? tags;
  /// A list of ingress URLs for the MicroVM:
  final pulumi.Input<List<MicrovmUrl>?>? urls;
  /// The ID of the VPC to place the MicroVM in. Only valid when `networking` is `vpc`.
  final pulumi.Input<String?>? vpcUuid;

  /// Creates a new [MicrovmState].
  /// [autoPause] Auto-pause configuration. When omitted, the product default (enabled) applies.
  /// [autoResume] Whether the MicroVM resumes automatically on incoming HTTP traffic. When omitted, the product default (enabled) applies.
  /// [createdAt] The date and time the MicroVM was created.
  /// [currentState] The observed lifecycle state of the MicroVM, such as `running` or `paused`.
  /// [digitaloceanUrn] The uniform resource name (URN) for the MicroVM.
  /// [egressPolicy] An outbound allow list. When omitted, egress is unrestricted; a MicroVM restored from a checkpoint inherits its origin's policy. Only valid with public networking, and a change forces a new MicroVM.
  /// [environment] A map of environment variables to pass to the workload.
  /// [failureReason] A description of the failure when `currentState` is `failed`.
  /// [httpPort] The port the workload serves HTTP on.
  /// [httpProtocol] The HTTP protocol the workload serves: `http` or `http2`.
  /// [ingressEnabled] Whether the MicroVM is created with a default public ingress URL. Defaults to `true`. Set to `false` to create the MicroVM without a default URL; additional URLs can be added later with the `digitalocean.MicrovmIngress` resource. This is a create-time option, so a change forces a new MicroVM.
  /// [name] The name of the MicroVM. A change renames the MicroVM in place.
  /// [networking] The networking mode: `public` or `vpc`.
  /// [ports] A list of guest ports to open for ingress. Defaults to `httpPort` only.
  /// [privileged] Whether the workload runs under the privileged profile, which an image that runs its own container engine (Docker) needs. When omitted, your team's default applies: privileged when Docker workloads are enabled for the team. Set to `false` to create an unprivileged MicroVM on such a team. Only valid with `source.oci_ref`. This is a create-time option, so a change forces a new MicroVM.
  /// [region] The slug of the region to create the MicroVM in. Required when creating from `source.oci_ref`; inherited from the checkpoint when omitted on a restore.
  /// [size] The compute size of the MicroVM. Required when creating from `source.oci_ref`; inherited from the checkpoint when omitted on a restore.
  /// [source] What the MicroVM runs. Exactly one of the following must be set:
  /// [state] The desired lifecycle state: `running` or `paused`. Defaults to `running`. When `autoPause` is enabled, a MicroVM that the platform has paused is not resumed to match `running`.
  /// [tags] A list of tag names to apply to the MicroVM. A change replaces the tag set in place.
  /// [urls] A list of ingress URLs for the MicroVM:
  /// [vpcUuid] The ID of the VPC to place the MicroVM in. Only valid when `networking` is `vpc`.
  const MicrovmState({
    this.autoPause,
    this.autoResume,
    this.createdAt,
    this.currentState,
    this.digitaloceanUrn,
    this.egressPolicy,
    this.environment,
    this.failureReason,
    this.httpPort,
    this.httpProtocol,
    this.ingressEnabled,
    this.name,
    this.networking,
    this.ports,
    this.privileged,
    this.region,
    this.size,
    this.source,
    this.state,
    this.tags,
    this.urls,
    this.vpcUuid,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoPause': ?pulumi.Input.mapOptionalInputValue<MicrovmAutoPause, Map<String, dynamic>>(autoPause, (value) => value.toMap()),
      'autoResume': ?autoResume,
      'createdAt': ?createdAt,
      'currentState': ?currentState,
      'digitaloceanUrn': ?digitaloceanUrn,
      'egressPolicy': ?pulumi.Input.mapOptionalInputValue<MicrovmEgressPolicy, Map<String, dynamic>>(egressPolicy, (value) => value.toMap()),
      'environment': ?environment,
      'failureReason': ?failureReason,
      'httpPort': ?httpPort,
      'httpProtocol': ?httpProtocol,
      'ingressEnabled': ?ingressEnabled,
      'name': ?name,
      'networking': ?networking,
      'ports': ?ports,
      'privileged': ?privileged,
      'region': ?region,
      'size': ?pulumi.Input.mapOptionalInputValue<MicrovmSize, Map<String, dynamic>>(size, (value) => value.toMap()),
      'source': ?pulumi.Input.mapOptionalInputValue<MicrovmSource, Map<String, dynamic>>(source, (value) => value.toMap()),
      'state': ?state,
      'tags': ?tags,
      'urls': ?pulumi.Input.mapOptionalInputValue<List<MicrovmUrl>, List<Map<String, dynamic>>>(urls, (value) => pulumi.Input.encodeList<MicrovmUrl, Map<String, dynamic>>(value, (value) => value.toMap())),
      'vpcUuid': ?vpcUuid,
    };
  }

  factory MicrovmState.fromMap(Map<String, dynamic> map) {
    return MicrovmState(
      autoPause: (() { final guardedValue = map['autoPause']; if (guardedValue == null) return null; return pulumi.Input.fromValue(MicrovmAutoPause.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      autoResume: (() { final guardedValue = map['autoResume']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      createdAt: (() { final guardedValue = map['createdAt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      currentState: (() { final guardedValue = map['currentState']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      digitaloceanUrn: (() { final guardedValue = map['digitaloceanUrn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      egressPolicy: (() { final guardedValue = map['egressPolicy']; if (guardedValue == null) return null; return pulumi.Input.fromValue(MicrovmEgressPolicy.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      environment: (() { final guardedValue = map['environment']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      failureReason: (() { final guardedValue = map['failureReason']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      httpPort: (() { final guardedValue = map['httpPort']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      httpProtocol: (() { final guardedValue = map['httpProtocol']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      ingressEnabled: (() { final guardedValue = map['ingressEnabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      networking: (() { final guardedValue = map['networking']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      ports: (() { final guardedValue = map['ports']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<int>()); })(),
      privileged: (() { final guardedValue = map['privileged']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      size: (() { final guardedValue = map['size']; if (guardedValue == null) return null; return pulumi.Input.fromValue(MicrovmSize.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      source: (() { final guardedValue = map['source']; if (guardedValue == null) return null; return pulumi.Input.fromValue(MicrovmSource.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      state: (() { final guardedValue = map['state']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tags: (() { final guardedValue = map['tags']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      urls: (() { final guardedValue = map['urls']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<MicrovmUrl>(guardedValue, (value) => MicrovmUrl.fromMap((value as Map).cast<String, dynamic>()))); })(),
      vpcUuid: (() { final guardedValue = map['vpcUuid']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
