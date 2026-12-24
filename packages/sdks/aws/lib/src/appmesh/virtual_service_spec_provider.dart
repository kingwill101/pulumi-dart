// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_service_spec_provider_virtual_node.dart';
import 'virtual_service_spec_provider_virtual_router.dart';

class const VirtualServiceSpecProvider({
  /// Virtual node associated with a virtual service. See `virtualNode` Block for details.
  final pulumi.Input<VirtualServiceSpecProviderVirtualNode?>? virtualNode,

  /// Virtual router associated with a virtual service. See `virtualRouter` Block for details.
  final pulumi.Input<VirtualServiceSpecProviderVirtualRouter?>? virtualRouter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'virtualNode':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualServiceSpecProviderVirtualNode,
            Map<String, dynamic>
          >(virtualNode, (value) => value.toMap()),
      'virtualRouter':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualServiceSpecProviderVirtualRouter,
            Map<String, dynamic>
          >(virtualRouter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      virtualNode: pulumi.decodeOptionalObjectInput(
        map['virtualNode'],
        VirtualServiceSpecProviderVirtualNode.fromMap,
      ),
      virtualRouter: pulumi.decodeOptionalObjectInput(
        map['virtualRouter'],
        VirtualServiceSpecProviderVirtualRouter.fromMap,
      ),
    );
  }
}
