// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Allow the producer to specify which consumers can connect to it.
class const ConsumerPscConfigResponse({
  /// This is used in PSC consumer ForwardingRule to control whether the PSC endpoint can be accessed from another region.
  required final pulumi.Input<bool> disableGlobalAccess,

  /// The resource path of the consumer network where PSC connections are allowed to be created in. Note, this network does not need be in the ConsumerPscConfig.project in the case of SharedVPC. Example: projects/{projectNumOrId}/global/networks/{networkId}.
  required final pulumi.Input<String> network,

  /// The consumer project where PSC connections are allowed to be created in.
  required final pulumi.Input<String> project,

  /// Overall state of PSC Connections management for this consumer psc config.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableGlobalAccess': disableGlobalAccess,
      'network': network,
      'project': project,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableGlobalAccess: pulumi.decodeInput(
        map['disableGlobalAccess'],
        pulumi.decodeBool,
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
