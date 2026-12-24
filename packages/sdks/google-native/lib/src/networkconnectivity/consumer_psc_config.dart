// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Allow the producer to specify which consumers can connect to it.
class const ConsumerPscConfig({
  /// This is used in PSC consumer ForwardingRule to control whether the PSC endpoint can be accessed from another region.
  final pulumi.Input<bool?>? disableGlobalAccess,

  /// The resource path of the consumer network where PSC connections are allowed to be created in. Note, this network does not need be in the ConsumerPscConfig.project in the case of SharedVPC. Example: projects/{projectNumOrId}/global/networks/{networkId}.
  final pulumi.Input<String?>? network,

  /// The consumer project where PSC connections are allowed to be created in.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableGlobalAccess': ?disableGlobalAccess,
      'network': ?network,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableGlobalAccess: pulumi.decodeOptionalInput(
        map['disableGlobalAccess'],
        pulumi.decodeBool,
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
