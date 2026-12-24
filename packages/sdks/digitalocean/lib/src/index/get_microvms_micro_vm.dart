// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_microvms_micro_vm_auto_pause.dart';
import 'get_microvms_micro_vm_egress_policy.dart';
import 'get_microvms_micro_vm_size.dart';
import 'get_microvms_micro_vm_source.dart';
import 'get_microvms_micro_vm_url.dart';

class const GetMicrovmsMicroVm({
  /// Auto-pause configuration. idleTimeout updates in place; changing enabled forces recreation.
  required final pulumi.Input<List<GetMicrovmsMicroVmAutoPause>> autoPauses,

  /// Whether the MicroVM should auto-resume on request. Forces recreation on change: the MicroVMs API has no in-place update path for auto_resume.
  required final pulumi.Input<bool> autoResume,

  /// The creation timestamp for the MicroVM
  required final pulumi.Input<String> createdAt,

  /// Observed lifecycle state of the MicroVM
  required final pulumi.Input<String> currentState,

  /// Outbound allow list for the MicroVM. Omit for unrestricted egress. Public networking only; fixed at create, so a change forces recreation. With a policy set, only HTTP and HTTPS through the platform proxy to allowed destinations works. A MicroVM restored from a checkpoint inherits the origin's policy.
  required final pulumi.Input<List<GetMicrovmsMicroVmEgressPolicy>>
  egressPolicies,

  /// Environment variables passed to the MicroVM
  required final pulumi.Input<Map<String, String>> environment,

  /// Human-readable explanation when currentState is failed
  required final pulumi.Input<String> failureReason,

  /// Port the MicroVM exposes over HTTP
  required final pulumi.Input<int> httpPort,

  /// HTTP protocol: 'http' or 'http2'
  required final pulumi.Input<String> httpProtocol,

  /// MicroVM ID
  required final pulumi.Input<String> id,

  /// Whether the MicroVM is created with a default public ingress URL. Defaults to true. Set to false to create the MicroVM without a default URL; additional URLs can be added later with the digitalocean.MicrovmIngress resource. This is a create-time option, so a change forces recreation.
  required final pulumi.Input<bool> ingressEnabled,

  /// Only return MicroVMs with this exact name.
  required final pulumi.Input<String> name,

  /// Networking mode: 'public' or 'vpc'
  required final pulumi.Input<String> networking,

  /// Guest ports open for ingress. Defaults to just httpPort when omitted.
  required final pulumi.Input<List<int>> ports,

  /// Whether the workload runs under the privileged profile, which an image that runs its own container engine (Docker) needs. When omitted, the team's default applies: privileged when Docker workloads are enabled for the team. Set to false to create an unprivileged MicroVM on such a team. Only valid with source.oci_ref. This is a create-time option, so a change forces recreation.
  required final pulumi.Input<bool> privileged,

  /// Only return MicroVMs in this region.
  required final pulumi.Input<String> region,

  /// Compute size. Required when creating from oci_ref; optional when restoring from a checkpoint (inherited).
  required final pulumi.Input<List<GetMicrovmsMicroVmSize>> sizes,

  /// Workload source. Exactly one of ociRef or checkpointId must be set.
  required final pulumi.Input<List<GetMicrovmsMicroVmSource>> sources,

  /// Desired lifecycle state: 'running' or 'paused'. Changes are applied by calling the microvm pause / resume action endpoints.
  required final pulumi.Input<String> state,
  required final pulumi.Input<List<String>> tags,

  /// Ingress URLs for the MicroVM
  required final pulumi.Input<List<GetMicrovmsMicroVmUrl>> urls,

  /// The uniform resource name (URN) for the MicroVM
  required final pulumi.Input<String> urn,

  /// UUID of the VPC to attach the MicroVM to. Only valid when networking is 'vpc'.
  required final pulumi.Input<String> vpcUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoPauses':
          pulumi.Input.mapInputValue<
            List<GetMicrovmsMicroVmAutoPause>,
            List<Map<String, dynamic>>
          >(
            autoPauses,
            (value) =>
                pulumi.Input.encodeList<
                  GetMicrovmsMicroVmAutoPause,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoResume': autoResume,
      'createdAt': createdAt,
      'currentState': currentState,
      'egressPolicies':
          pulumi.Input.mapInputValue<
            List<GetMicrovmsMicroVmEgressPolicy>,
            List<Map<String, dynamic>>
          >(
            egressPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetMicrovmsMicroVmEgressPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'environment': environment,
      'failureReason': failureReason,
      'httpPort': httpPort,
      'httpProtocol': httpProtocol,
      'id': id,
      'ingressEnabled': ingressEnabled,
      'name': name,
      'networking': networking,
      'ports': ports,
      'privileged': privileged,
      'region': region,
      'sizes':
          pulumi.Input.mapInputValue<
            List<GetMicrovmsMicroVmSize>,
            List<Map<String, dynamic>>
          >(
            sizes,
            (value) =>
                pulumi.Input.encodeList<
                  GetMicrovmsMicroVmSize,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sources':
          pulumi.Input.mapInputValue<
            List<GetMicrovmsMicroVmSource>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<
                  GetMicrovmsMicroVmSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': state,
      'tags': tags,
      'urls':
          pulumi.Input.mapInputValue<
            List<GetMicrovmsMicroVmUrl>,
            List<Map<String, dynamic>>
          >(
            urls,
            (value) =>
                pulumi.Input.encodeList<
                  GetMicrovmsMicroVmUrl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'urn': urn,
      'vpcUuid': vpcUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoPauses: pulumi.decodeInput(
        map['autoPauses'],
        (value) =>
            pulumi.decodeObjectList(value, GetMicrovmsMicroVmAutoPause.fromMap),
      ),
      autoResume: pulumi.decodeInput(map['autoResume'], pulumi.decodeBool),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      currentState: pulumi.decodeInput(
        map['currentState'],
        pulumi.decodeString,
      ),
      egressPolicies: pulumi.decodeInput(
        map['egressPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMicrovmsMicroVmEgressPolicy.fromMap,
        ),
      ),
      environment: pulumi.decodeInput(
        map['environment'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      failureReason: pulumi.decodeInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      httpPort: pulumi.decodeInput(map['httpPort'], pulumi.decodeInt),
      httpProtocol: pulumi.decodeInput(
        map['httpProtocol'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ingressEnabled: pulumi.decodeInput(
        map['ingressEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networking: pulumi.decodeInput(map['networking'], pulumi.decodeString),
      ports: pulumi.decodeInput(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      privileged: pulumi.decodeInput(map['privileged'], pulumi.decodeBool),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      sizes: pulumi.decodeInput(
        map['sizes'],
        (value) =>
            pulumi.decodeObjectList(value, GetMicrovmsMicroVmSize.fromMap),
      ),
      sources: pulumi.decodeInput(
        map['sources'],
        (value) =>
            pulumi.decodeObjectList(value, GetMicrovmsMicroVmSource.fromMap),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      urls: pulumi.decodeInput(
        map['urls'],
        (value) =>
            pulumi.decodeObjectList(value, GetMicrovmsMicroVmUrl.fromMap),
      ),
      urn: pulumi.decodeInput(map['urn'], pulumi.decodeString),
      vpcUuid: pulumi.decodeInput(map['vpcUuid'], pulumi.decodeString),
    );
  }
}
