// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_gateway_spec_backend_default.dart';
import 'get_virtual_gateway_spec_listener.dart';
import 'get_virtual_gateway_spec_logging.dart';

class const GetVirtualGatewaySpec({
  required final pulumi.Input<List<GetVirtualGatewaySpecBackendDefault>>
  backendDefaults,
  required final pulumi.Input<List<GetVirtualGatewaySpecListener>> listeners,
  required final pulumi.Input<List<GetVirtualGatewaySpecLogging>> loggings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendDefaults':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecBackendDefault>,
            List<Map<String, dynamic>>
          >(
            backendDefaults,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecBackendDefault,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'listeners':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecListener>,
            List<Map<String, dynamic>>
          >(
            listeners,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecListener,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loggings':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecLogging>,
            List<Map<String, dynamic>>
          >(
            loggings,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecLogging,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendDefaults: pulumi.decodeInput(
        map['backendDefaults'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecBackendDefault.fromMap,
        ),
      ),
      listeners: pulumi.decodeInput(
        map['listeners'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecListener.fromMap,
        ),
      ),
      loggings: pulumi.decodeInput(
        map['loggings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecLogging.fromMap,
        ),
      ),
    );
  }
}
