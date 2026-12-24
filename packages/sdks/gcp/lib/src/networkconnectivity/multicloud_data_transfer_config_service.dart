// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multicloud_data_transfer_config_service_state.dart';

class const MulticloudDataTransferConfigService({
  /// The name of the service, like "big-query" or "cloud-storage".
  /// This corresponds to the map key in the API.
  required final pulumi.Input<String> serviceName,

  /// (Output)
  /// The state and activation time details for the service.
  /// Structure is documented below.
  ///
  ///
  /// &lt;a name="nestedServicesStates"&gt;&lt;/a&gt;The `states` block contains:
  final pulumi.Input<List<MulticloudDataTransferConfigServiceState>?>? states,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceName': serviceName,
      'states':
          ?pulumi.Input.mapOptionalInputValue<
            List<MulticloudDataTransferConfigServiceState>,
            List<Map<String, dynamic>>
          >(
            states,
            (value) =>
                pulumi.Input.encodeList<
                  MulticloudDataTransferConfigServiceState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      states: pulumi.decodeOptionalInput(
        map['states'],
        (value) => pulumi.decodeObjectList(
          value,
          MulticloudDataTransferConfigServiceState.fromMap,
        ),
      ),
    );
  }
}
