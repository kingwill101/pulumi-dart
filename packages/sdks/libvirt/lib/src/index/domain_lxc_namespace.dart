// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_lxc_namespace_share_ipc.dart';
import 'domain_lxc_namespace_share_net.dart';
import 'domain_lxc_namespace_share_uts.dart';

class const DomainLxcNamespace({
  /// Configures sharing of the UTS namespace for the LXC guest instead of creating a private one.
  final pulumi.Input<DomainLxcNamespaceShareIpc?>? shareIpc,

  /// Configures sharing of the UTS namespace for the LXC guest instead of creating a private one.
  final pulumi.Input<DomainLxcNamespaceShareNet?>? shareNet,

  /// Configures sharing of the UTS namespace for the LXC guest instead of creating a private one.
  final pulumi.Input<DomainLxcNamespaceShareUts?>? shareUts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'shareIpc':
          ?pulumi.Input.mapOptionalInputValue<
            DomainLxcNamespaceShareIpc,
            Map<String, dynamic>
          >(shareIpc, (value) => value.toMap()),
      'shareNet':
          ?pulumi.Input.mapOptionalInputValue<
            DomainLxcNamespaceShareNet,
            Map<String, dynamic>
          >(shareNet, (value) => value.toMap()),
      'shareUts':
          ?pulumi.Input.mapOptionalInputValue<
            DomainLxcNamespaceShareUts,
            Map<String, dynamic>
          >(shareUts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      shareIpc: pulumi.decodeOptionalObjectInput(
        map['shareIpc'],
        DomainLxcNamespaceShareIpc.fromMap,
      ),
      shareNet: pulumi.decodeOptionalObjectInput(
        map['shareNet'],
        DomainLxcNamespaceShareNet.fromMap,
      ),
      shareUts: pulumi.decodeOptionalObjectInput(
        map['shareUts'],
        DomainLxcNamespaceShareUts.fromMap,
      ),
    );
  }
}
