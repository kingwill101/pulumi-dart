// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'microvm_auto_pause.dart';
import 'microvm_egress_policy.dart';
import 'microvm_size.dart';
import 'microvm_source.dart';
import 'microvm_url.dart';

/// Input properties used for looking up and filtering Microvm resources.
class const MicrovmState({
  /// Auto-pause configuration. When omitted, the product default (enabled) applies.
  final pulumi.Input<MicrovmAutoPause?>? autoPause,

  /// Whether the MicroVM resumes automatically on incoming HTTP traffic. When omitted, the product default (enabled) applies.
  final pulumi.Input<bool?>? autoResume,

  /// The date and time the MicroVM was created.
  final pulumi.Input<String?>? createdAt,

  /// The observed lifecycle state of the MicroVM, such as `running` or `paused`.
  final pulumi.Input<String?>? currentState,

  /// The uniform resource name (URN) for the MicroVM.
  final pulumi.Input<String?>? digitaloceanUrn,

  /// An outbound allow list. When omitted, egress is unrestricted; a MicroVM restored from a checkpoint inherits its origin's policy. Only valid with public networking, and a change forces a new MicroVM.
  final pulumi.Input<MicrovmEgressPolicy?>? egressPolicy,

  /// A map of environment variables to pass to the workload.
  final pulumi.Input<Map<String, String>?>? environment,

  /// A description of the failure when `currentState` is `failed`.
  final pulumi.Input<String?>? failureReason,

  /// The port the workload serves HTTP on.
  final pulumi.Input<int?>? httpPort,

  /// The HTTP protocol the workload serves: `http` or `http2`.
  final pulumi.Input<String?>? httpProtocol,

  /// Whether the MicroVM is created with a default public ingress URL. Defaults to `true`. Set to `false` to create the MicroVM without a default URL; additional URLs can be added later with the `digitalocean.MicrovmIngress` resource. This is a create-time option, so a change forces a new MicroVM.
  final pulumi.Input<bool?>? ingressEnabled,

  /// The name of the MicroVM. A change renames the MicroVM in place.
  final pulumi.Input<String?>? name,

  /// The networking mode: `public` or `vpc`.
  final pulumi.Input<String?>? networking,

  /// A list of guest ports to open for ingress. Defaults to `httpPort` only.
  final pulumi.Input<List<int>?>? ports,

  /// Whether the workload runs under the privileged profile, which an image that runs its own container engine (Docker) needs. When omitted, your team's default applies: privileged when Docker workloads are enabled for the team. Set to `false` to create an unprivileged MicroVM on such a team. Only valid with `source.oci_ref`. This is a create-time option, so a change forces a new MicroVM.
  final pulumi.Input<bool?>? privileged,

  /// The slug of the region to create the MicroVM in. Required when creating from `source.oci_ref`; inherited from the checkpoint when omitted on a restore.
  final pulumi.Input<String?>? region,

  /// The compute size of the MicroVM. Required when creating from `source.oci_ref`; inherited from the checkpoint when omitted on a restore.
  final pulumi.Input<MicrovmSize?>? size,

  /// What the MicroVM runs. Exactly one of the following must be set:
  final pulumi.Input<MicrovmSource?>? source,

  /// The desired lifecycle state: `running` or `paused`. Defaults to `running`. When `autoPause` is enabled, a MicroVM that the platform has paused is not resumed to match `running`.
  final pulumi.Input<String?>? state,

  /// A list of tag names to apply to the MicroVM. A change replaces the tag set in place.
  final pulumi.Input<List<String>?>? tags,

  /// A list of ingress URLs for the MicroVM:
  final pulumi.Input<List<MicrovmUrl>?>? urls,

  /// The ID of the VPC to place the MicroVM in. Only valid when `networking` is `vpc`.
  final pulumi.Input<String?>? vpcUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoPause':
          ?pulumi.Input.mapOptionalInputValue<
            MicrovmAutoPause,
            Map<String, dynamic>
          >(autoPause, (value) => value.toMap()),
      'autoResume': ?autoResume,
      'createdAt': ?createdAt,
      'currentState': ?currentState,
      'digitaloceanUrn': ?digitaloceanUrn,
      'egressPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            MicrovmEgressPolicy,
            Map<String, dynamic>
          >(egressPolicy, (value) => value.toMap()),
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
      'size':
          ?pulumi.Input.mapOptionalInputValue<
            MicrovmSize,
            Map<String, dynamic>
          >(size, (value) => value.toMap()),
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            MicrovmSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'state': ?state,
      'tags': ?tags,
      'urls':
          ?pulumi.Input.mapOptionalInputValue<
            List<MicrovmUrl>,
            List<Map<String, dynamic>>
          >(
            urls,
            (value) =>
                pulumi.Input.encodeList<MicrovmUrl, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'vpcUuid': ?vpcUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoPause: pulumi.decodeOptionalObjectInput(
        map['autoPause'],
        MicrovmAutoPause.fromMap,
      ),
      autoResume: pulumi.decodeOptionalInput(
        map['autoResume'],
        pulumi.decodeBool,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      currentState: pulumi.decodeOptionalInput(
        map['currentState'],
        pulumi.decodeString,
      ),
      digitaloceanUrn: pulumi.decodeOptionalInput(
        map['digitaloceanUrn'],
        pulumi.decodeString,
      ),
      egressPolicy: pulumi.decodeOptionalObjectInput(
        map['egressPolicy'],
        MicrovmEgressPolicy.fromMap,
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      failureReason: pulumi.decodeOptionalInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      httpPort: pulumi.decodeOptionalInput(map['httpPort'], pulumi.decodeInt),
      httpProtocol: pulumi.decodeOptionalInput(
        map['httpProtocol'],
        pulumi.decodeString,
      ),
      ingressEnabled: pulumi.decodeOptionalInput(
        map['ingressEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networking: pulumi.decodeOptionalInput(
        map['networking'],
        pulumi.decodeString,
      ),
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      privileged: pulumi.decodeOptionalInput(
        map['privileged'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      size: pulumi.decodeOptionalObjectInput(map['size'], MicrovmSize.fromMap),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        MicrovmSource.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      urls: pulumi.decodeOptionalInput(
        map['urls'],
        (value) => pulumi.decodeObjectList(value, MicrovmUrl.fromMap),
      ),
      vpcUuid: pulumi.decodeOptionalInput(map['vpcUuid'], pulumi.decodeString),
    );
  }
}
