// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'microvm_idle_policy.dart';
import 'microvm_logging.dart';
import 'microvm_timeouts.dart';

/// Input properties used for looking up and filtering Microvm resources.
class const MicrovmState({
  /// List of egress network connector ARNs for outbound connectivity. Changing this value creates a new resource.
  final pulumi.Input<List<String>?>? egressNetworkConnectors,

  /// HTTPS endpoint URL for communicating with the MicroVM.
  final pulumi.Input<String?>? endpoint,

  /// ARN of the IAM role assumed by the MicroVM during execution. Changing this value creates a new resource.
  final pulumi.Input<String?>? executionRoleArn,

  /// Configuration controlling automatic suspend and resume behavior. See below. Changing this value creates a new resource.
  final pulumi.Input<MicrovmIdlePolicy?>? idlePolicy,

  /// ARN of the MicroVM image to run. Changing this value creates a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? imageArn,

  /// Version of the MicroVM image to run. Defaults to the latest active version. Changing this value creates a new resource.
  final pulumi.Input<String?>? imageVersion,

  /// List of ingress network connector ARNs for inbound connectivity. Changing this value creates a new resource.
  final pulumi.Input<List<String>?>? ingressNetworkConnectors,

  /// Logging configuration for the MicroVM. See below. Changing this value creates a new resource.
  final pulumi.Input<MicrovmLogging?>? logging,

  /// Maximum duration in seconds that the MicroVM can exist before the platform terminates it. Valid range: `1`–`28800` (8 hours). Changing this value creates a new resource.
  final pulumi.Input<int?>? maximumDurationInSeconds,

  /// Unique identifier of the MicroVM.
  final pulumi.Input<String?>? microvmId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// String payload (maximum 16 KB) delivered to the `/run` lifecycle hook when the MicroVM starts. Changing this value creates a new resource.
  final pulumi.Input<String?>? runHookPayload,

  /// Timestamp when the MicroVM first started, in RFC 3339 format.
  final pulumi.Input<String?>? startedAt,

  /// Current lifecycle state of the MicroVM (e.g., `RUNNING`).
  final pulumi.Input<String?>? state,
  final pulumi.Input<MicrovmTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressNetworkConnectors': ?egressNetworkConnectors,
      'endpoint': ?endpoint,
      'executionRoleArn': ?executionRoleArn,
      'idlePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            MicrovmIdlePolicy,
            Map<String, dynamic>
          >(idlePolicy, (value) => value.toMap()),
      'imageArn': ?imageArn,
      'imageVersion': ?imageVersion,
      'ingressNetworkConnectors': ?ingressNetworkConnectors,
      'logging':
          ?pulumi.Input.mapOptionalInputValue<
            MicrovmLogging,
            Map<String, dynamic>
          >(logging, (value) => value.toMap()),
      'maximumDurationInSeconds': ?maximumDurationInSeconds,
      'microvmId': ?microvmId,
      'region': ?region,
      'runHookPayload': ?runHookPayload,
      'startedAt': ?startedAt,
      'state': ?state,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            MicrovmTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressNetworkConnectors: pulumi.decodeOptionalInput(
        map['egressNetworkConnectors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      executionRoleArn: pulumi.decodeOptionalInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      idlePolicy: pulumi.decodeOptionalObjectInput(
        map['idlePolicy'],
        MicrovmIdlePolicy.fromMap,
      ),
      imageArn: pulumi.decodeOptionalInput(
        map['imageArn'],
        pulumi.decodeString,
      ),
      imageVersion: pulumi.decodeOptionalInput(
        map['imageVersion'],
        pulumi.decodeString,
      ),
      ingressNetworkConnectors: pulumi.decodeOptionalInput(
        map['ingressNetworkConnectors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logging: pulumi.decodeOptionalObjectInput(
        map['logging'],
        MicrovmLogging.fromMap,
      ),
      maximumDurationInSeconds: pulumi.decodeOptionalInput(
        map['maximumDurationInSeconds'],
        pulumi.decodeInt,
      ),
      microvmId: pulumi.decodeOptionalInput(
        map['microvmId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      runHookPayload: pulumi.decodeOptionalInput(
        map['runHookPayload'],
        pulumi.decodeString,
      ),
      startedAt: pulumi.decodeOptionalInput(
        map['startedAt'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        MicrovmTimeouts.fromMap,
      ),
    );
  }
}
