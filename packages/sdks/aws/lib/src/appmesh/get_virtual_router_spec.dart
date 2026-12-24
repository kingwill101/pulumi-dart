// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_router_spec_listener.dart';

class const GetVirtualRouterSpec({
  required final pulumi.Input<List<GetVirtualRouterSpecListener>> listeners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'listeners':
          pulumi.Input.mapInputValue<
            List<GetVirtualRouterSpecListener>,
            List<Map<String, dynamic>>
          >(
            listeners,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualRouterSpecListener,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      listeners: pulumi.decodeInput(
        map['listeners'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualRouterSpecListener.fromMap,
        ),
      ),
    );
  }
}
