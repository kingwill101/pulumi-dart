// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_pool_item_response.dart';

class const BackendBaseParametersResponsePool({
  /// The list of backend entities belonging to a pool.
  final pulumi.Input<List<BackendPoolItemResponse>?>? services,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'services':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackendPoolItemResponse>,
            List<Map<String, dynamic>>
          >(
            services,
            (value) =>
                pulumi.Input.encodeList<
                  BackendPoolItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      services: pulumi.decodeOptionalInput(
        map['services'],
        (value) =>
            pulumi.decodeObjectList(value, BackendPoolItemResponse.fromMap),
      ),
    );
  }
}
