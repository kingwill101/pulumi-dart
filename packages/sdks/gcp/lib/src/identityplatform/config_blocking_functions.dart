// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_blocking_functions_forward_inbound_credentials.dart';
import 'config_blocking_functions_trigger.dart';

class const ConfigBlockingFunctions({
  /// The user credentials to include in the JWT payload that is sent to the registered Blocking Functions.
  /// Structure is documented below.
  final pulumi.Input<ConfigBlockingFunctionsForwardInboundCredentials?>?
  forwardInboundCredentials,

  /// Map of Trigger to event type. Key should be one of the supported event types: "beforeCreate", "beforeSignIn".
  /// Structure is documented below.
  required final pulumi.Input<List<ConfigBlockingFunctionsTrigger>> triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forwardInboundCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigBlockingFunctionsForwardInboundCredentials,
            Map<String, dynamic>
          >(forwardInboundCredentials, (value) => value.toMap()),
      'triggers':
          pulumi.Input.mapInputValue<
            List<ConfigBlockingFunctionsTrigger>,
            List<Map<String, dynamic>>
          >(
            triggers,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigBlockingFunctionsTrigger,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forwardInboundCredentials: pulumi.decodeOptionalObjectInput(
        map['forwardInboundCredentials'],
        ConfigBlockingFunctionsForwardInboundCredentials.fromMap,
      ),
      triggers: pulumi.decodeInput(
        map['triggers'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigBlockingFunctionsTrigger.fromMap,
        ),
      ),
    );
  }
}
