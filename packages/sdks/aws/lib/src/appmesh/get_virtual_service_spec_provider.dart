// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_service_spec_provider_virtual_node.dart';
import 'get_virtual_service_spec_provider_virtual_router.dart';

class const GetVirtualServiceSpecProvider({
  required final pulumi.Input<List<GetVirtualServiceSpecProviderVirtualNode>>
  virtualNodes,
  required final pulumi.Input<List<GetVirtualServiceSpecProviderVirtualRouter>>
  virtualRouters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'virtualNodes':
          pulumi.Input.mapInputValue<
            List<GetVirtualServiceSpecProviderVirtualNode>,
            List<Map<String, dynamic>>
          >(
            virtualNodes,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualServiceSpecProviderVirtualNode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'virtualRouters':
          pulumi.Input.mapInputValue<
            List<GetVirtualServiceSpecProviderVirtualRouter>,
            List<Map<String, dynamic>>
          >(
            virtualRouters,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualServiceSpecProviderVirtualRouter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      virtualNodes: pulumi.decodeInput(
        map['virtualNodes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualServiceSpecProviderVirtualNode.fromMap,
        ),
      ),
      virtualRouters: pulumi.decodeInput(
        map['virtualRouters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualServiceSpecProviderVirtualRouter.fromMap,
        ),
      ),
    );
  }
}
